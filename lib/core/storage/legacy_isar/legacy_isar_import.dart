import 'dart:io';

import 'package:drift/drift.dart';
import 'package:isar_community/isar.dart';
import 'package:path_provider/path_provider.dart';
import 'package:seek_player/core/crash_reporter.dart';
import 'package:seek_player/core/storage/app_database.dart';
import 'package:seek_player/core/storage/legacy_isar/bookmark_entity.dart';
import 'package:seek_player/core/storage/legacy_isar/daily_track_stat_entity.dart';
import 'package:seek_player/core/storage/legacy_isar/isar_open_diagnostics.dart';
import 'package:seek_player/core/storage/legacy_isar/lyrics_entity.dart';
import 'package:seek_player/core/storage/legacy_isar/period_stat_entity.dart';
import 'package:seek_player/core/storage/legacy_isar/playlist_entity.dart';
import 'package:seek_player/core/storage/legacy_isar/track_cover_entity.dart';
import 'package:seek_player/core/storage/legacy_isar/track_entity.dart';
import 'package:seek_player/core/storage/legacy_isar/track_fingerprint_entity.dart';
import 'package:seek_player/core/storage/preferences_service.dart';
import 'package:seek_player/features/playlists/models/playlist_entity.dart'
    as model;

/// 匯入已處理過(成功、沒有舊資料、或舊資料開不起來)就不再嘗試。
const _doneKey = 'isar_to_drift_import_done';

const _isarName = 'seek_player';

/// 匯入完成後舊資料檔改成這個副檔名留作備份(不再被當成待匯入的資料);
/// 之後移除 Isar 相依時一併刪除。「重置」會連它一起清掉。
const legacyIsarBackupSuffix = '.imported';

enum LegacyIsarImportResult {
  /// 先前已處理過,這次什麼都沒做。
  alreadyDone,

  /// 沒有舊資料檔(全新安裝)。
  noLegacyData,

  /// 舊資料已匯入 drift。
  imported,

  /// 舊資料開不起來或匯入失敗(已回報),drift 維持原狀。
  failed,
}

/// 舊版 Isar 資料庫 → drift 的一次性匯入,在 main() 開好 drift 後、
/// 其他初始化之前呼叫一次。歌詞背景 isolate 不需要呼叫(它只會在 app
/// 啟動後才被叫起來)。
///
/// - 舊資料檔開不起來:回報後標記為已處理,不再嘗試(以空資料庫繼續,
///   app 仍可使用;舊檔原地保留)。
/// - 開得起來但寫入 drift 失敗:整個交易回復、不標記,下次啟動再試。
/// - 成功:舊檔改名備份,標記為已處理。
Future<LegacyIsarImportResult> importLegacyIsarIfNeeded(
  AppDatabase db,
  PreferencesService prefs,
) async {
  if (prefs.getBool(_doneKey) ?? false) {
    return LegacyIsarImportResult.alreadyDone;
  }
  final dir = await getApplicationDocumentsDirectory();
  final file = File('${dir.path}/$_isarName.isar');
  if (!file.existsSync()) {
    await prefs.setBool(_doneKey, true);
    return LegacyIsarImportResult.noLegacyData;
  }

  final Isar isar;
  try {
    isar = await _openWithRetry(dir.path);
  } catch (e, s) {
    reportError(e, s, reason: 'Isar → drift 匯入:舊資料庫開啟失敗,以空資料庫繼續');
    await prefs.setBool(_doneKey, true);
    return LegacyIsarImportResult.failed;
  }

  try {
    await _copy(isar, db);
  } catch (e, s) {
    reportError(e, s, reason: 'Isar → drift 匯入:寫入失敗,下次啟動再試');
    await isar.close();
    return LegacyIsarImportResult.failed;
  }

  await prefs.setBool(_doneKey, true);
  await isar.close();
  await _backupLegacyFiles(dir.path);
  return LegacyIsarImportResult.imported;
}

/// 刪除舊 Isar 資料檔與匯入後留下的備份(「重置」手動清除時用)。
Future<void> deleteLegacyIsarFiles() async {
  final dir = await getApplicationDocumentsDirectory();
  for (final name in [
    '$_isarName.isar',
    '$_isarName.isar.lock',
    '$_isarName.isar$legacyIsarBackupSuffix',
  ]) {
    final file = File('${dir.path}/$name');
    if (file.existsSync()) await file.delete();
  }
}

/// 開啟失敗時先蒐集診斷資訊(kernel 版本、ABI、資料檔狀態)寫進 Crashlytics
/// 自訂金鑰,稍等後重試一次(排除暫時性的鎖檔競爭);仍失敗就把錯誤拋出。
Future<Isar> _openWithRetry(String directory) async {
  try {
    return await _open(directory);
  } catch (error) {
    final diagnostics = await collectIsarOpenDiagnostics(
      directory: directory,
      name: _isarName,
      error: error,
    );
    await setCrashKeys(diagnostics);

    await Future<void>.delayed(const Duration(milliseconds: 500));
    try {
      final isar = await _open(directory);
      await setCrashKeys({'isar_open_retry': 'succeeded'});
      return isar;
    } catch (retryError) {
      await setCrashKeys({'isar_open_retry': 'failed: $retryError'});
      rethrow;
    }
  }
}

Future<Isar> _open(String directory) {
  return Isar.open(
    // 清單必須與舊版完全一致:開啟時不在清單內的 collection 可能被刪除。
    [
      DailyTrackStatEntitySchema,
      PeriodStatEntitySchema,
      LyricsEntitySchema,
      PlaylistEntitySchema,
      BookmarkEntitySchema,
      TrackEntitySchema,
      TrackCoverEntitySchema,
      TrackFingerprintEntitySchema,
    ],
    directory: directory,
    name: _isarName,
  );
}

/// 把 Isar 全部 collection 寫進 drift(同一個交易)。先清空各表:上次匯入
/// 寫完但還沒標記就中斷時,重跑不會重複。id 原樣沿用。
Future<void> _copy(Isar isar, AppDatabase db) async {
  final tracks = await isar.trackEntitys.where().findAll();
  final lyrics = await isar.lyricsEntitys.where().findAll();
  final playlists = await isar.playlistEntitys.where().findAll();
  final bookmarks = await isar.bookmarkEntitys.where().findAll();
  final days = await isar.dailyTrackStatEntitys.where().findAll();
  final periods = await isar.periodStatEntitys.where().findAll();
  final covers = await isar.trackCoverEntitys.where().findAll();
  final fingerprints = await isar.trackFingerprintEntitys.where().findAll();

  // Isar 沒有對 (day, trackId) 設唯一索引,drift 有:重複的合併次數與時長。
  final mergedDays = <(String, String), DailyTrackStatEntity>{};
  for (final d in days) {
    final existing = mergedDays[(d.day, d.trackId)];
    if (existing == null) {
      mergedDays[(d.day, d.trackId)] = d;
    } else {
      existing
        ..playCount += d.playCount
        ..listenMs += d.listenMs;
    }
  }

  await db.transaction(() async {
    for (final table in db.allTables) {
      await db.delete(table).go();
    }
    await db.batch((batch) {
      batch
        ..insertAll(db.tracks, [
          for (final t in tracks)
            TracksCompanion.insert(
              id: Value(t.id),
              path: t.path,
              trackId: t.trackId,
              sizeBytes: t.sizeBytes,
              modifiedMs: t.modifiedMs,
              title: Value(t.title),
              artist: Value(t.artist),
              album: Value(t.album),
              albumId: Value(t.albumId),
              durationMs: Value(t.durationMs),
              coverImagePath: Value(t.coverImagePath),
              coverColorValue: Value(t.coverColorValue),
              lyricsSha256: Value(t.lyricsSha256),
              addedAt: t.addedAt,
              updatedAt: t.updatedAt,
            ),
        ], mode: InsertMode.insertOrIgnore)
        // 一首一筆(trackId 唯一):依 id 由小到大寫入,重複的留先寫入的那筆,
        // 與舊版「查詢取第一筆」讀到的是同一筆。
        ..insertAll(db.trackLyrics, [
          for (final l in lyrics)
            TrackLyricsCompanion.insert(
              id: Value(l.id),
              trackId: l.trackId,
              title: l.title,
              format: l.format,
              source: l.source,
              kind: l.kind,
              content: l.content,
              jobId: Value(l.jobId),
              addedAt: l.addedAt,
            ),
        ], mode: InsertMode.insertOrIgnore)
        ..insertAll(db.playlists, [
          for (final p in playlists)
            PlaylistsCompanion.insert(
              id: Value(p.id),
              name: p.name,
              trackIds: p.trackIds,
              createdAt: p.createdAt,
              isFavorites: p.isFavorites,
              isRecentlyPlayed: p.isRecentlyPlayed,
              recentlyPlayed: [
                for (final e in p.recentlyPlayed)
                  _recentlyPlayed(e.trackId, e.playedAt),
              ],
              lastPlayedAt: Value(p.lastPlayedAt),
              sortField: Value(p.sortField),
              sortDescending: Value(p.sortDescending),
            ),
        ])
        ..insertAll(db.bookmarks, [
          for (final b in bookmarks)
            BookmarksCompanion.insert(
              id: Value(b.id),
              uuid: b.uuid,
              trackId: b.trackId,
              title: b.title,
              positionMs: b.positionMs,
              note: Value(b.note),
              createdAt: b.createdAt,
            ),
        ])
        ..insertAll(db.dailyTrackStats, [
          for (final d in mergedDays.values)
            DailyTrackStatsCompanion.insert(
              id: Value(d.id),
              day: d.day,
              trackId: d.trackId,
              title: d.title,
              playCount: d.playCount,
              listenMs: d.listenMs,
            ),
        ])
        ..insertAll(db.periodStats, [
          for (final p in periods)
            PeriodStatsCompanion.insert(
              id: Value(p.id),
              period: p.period,
              playCount: p.playCount,
              listenMs: p.listenMs,
            ),
        ], mode: InsertMode.insertOrIgnore)
        ..insertAll(db.legacyTrackCovers, [
          for (final c in covers)
            LegacyTrackCoversCompanion.insert(
              id: Value(c.id),
              trackId: c.trackId,
              imagePath: c.imagePath,
              colorValue: Value(c.colorValue),
            ),
        ])
        ..insertAll(db.legacyTrackFingerprints, [
          for (final f in fingerprints)
            LegacyTrackFingerprintsCompanion.insert(
              id: Value(f.id),
              path: f.path,
              hash: f.hash,
            ),
        ]);
    });
  });
}

model.RecentlyPlayedEntry _recentlyPlayed(String trackId, DateTime playedAt) =>
    model.RecentlyPlayedEntry()
      ..trackId = trackId
      ..playedAt = playedAt;

Future<void> _backupLegacyFiles(String directory) async {
  try {
    final file = File('$directory/$_isarName.isar');
    if (file.existsSync()) {
      await file.rename('${file.path}$legacyIsarBackupSuffix');
    }
    final lock = File('$directory/$_isarName.isar.lock');
    if (lock.existsSync()) await lock.delete();
  } on FileSystemException catch (e, s) {
    // 改名失敗不影響使用:已標記為處理過,不會重複匯入。
    reportError(e, s, reason: 'Isar → drift 匯入:舊資料檔改名備份失敗');
  }
}
