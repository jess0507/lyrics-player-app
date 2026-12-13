import 'dart:async';
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart' show debugPrint;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:seek_player/core/backup/backup_state_store.dart';
import 'package:seek_player/core/crash_reporter.dart';
import 'package:seek_player/core/permissions/permission_service.dart';
import 'package:seek_player/core/storage/app_database.dart';
import 'package:seek_player/core/storage/app_database_provider.dart';
import 'package:seek_player/core/storage/entity_companions.dart';
import 'package:seek_player/core/storage/preferences_service.dart';
import 'package:seek_player/features/cover/providers/track_cover_color_provider.dart';
import 'package:seek_player/features/cover/providers/track_cover_provider.dart';
import 'package:seek_player/features/lyrics/models/lyrics_entity.dart';
import 'package:seek_player/features/lyrics/providers/lyrics_pending_sync_store.dart';
import 'package:seek_player/features/lyrics/providers/track_lyrics_provider.dart';
import 'package:seek_player/features/music_list/models/track_entity.dart';
import 'package:seek_player/features/music_list/providers/music_library_source_provider.dart';
import 'package:seek_player/features/playlists/models/playlist_entity.dart';
import 'package:seek_player/features/profile/statistics/models/daily_track_stat_entity.dart';
import 'package:seek_player/features/profile/statistics/services/statistics_service.dart';

/// trackId 改為音檔全檔 SHA-256(plans/38)後的新 flag;與 31 / 33 的 flag 分開,
/// 只跑過那兩版的開發機也會重跑。
///
/// 全新安裝(沒有任何舊資料)由 main() 直接設為 true,不必等遷移流程判斷。
const trackIdentityMigrationDoneKey = 'track_identity_sha256_done';

enum TrackEntityMigrationStatus {
  /// 已完成(或沒有舊資料,不需要遷移)。
  done,

  /// 有舊資料、尚未開始。
  pending,

  /// 遷移中。
  running,

  /// 這次無法遷移(沒有音訊權限、掃到 0 首、或失敗),之後曲庫重新掃描時再試。
  deferred,
}

class TrackEntityMigration extends Notifier<TrackEntityMigrationStatus> {
  Future<void>? _inFlight;

  AppDatabase get _db => ref.read(appDatabaseProvider);

  @override
  TrackEntityMigrationStatus build() {
    final prefs = ref.read(preferencesServiceProvider);
    // 有沒有舊資料要查資料庫(非同步),留到 [_run] 判斷。
    return (prefs.getBool(trackIdentityMigrationDoneKey) ?? false)
        ? TrackEntityMigrationStatus.done
        : TrackEntityMigrationStatus.pending;
  }

  Future<void> runIfNeeded() {
    if (state == TrackEntityMigrationStatus.done) return Future.value();
    return _inFlight ??= _run().whenComplete(() => _inFlight = null);
  }

  Future<void> _run() async {
    if (!await _hasLegacyData()) {
      await ref
          .read(preferencesServiceProvider)
          .setBool(trackIdentityMigrationDoneKey, true);
      state = TrackEntityMigrationStatus.done;
      return;
    }
    if (!await permissionService.hasAudioPermission()) {
      state = TrackEntityMigrationStatus.deferred;
      return;
    }
    state = TrackEntityMigrationStatus.running;
    try {
      final stats = await _migrate();
      if (stats == null) {
        debugPrint('[TrackEntityMigration] 曲庫掃到 0 首,延後');
        state = TrackEntityMigrationStatus.deferred;
        return;
      }
      await ref
          .read(preferencesServiceProvider)
          .setBool(trackIdentityMigrationDoneKey, true);
      state = TrackEntityMigrationStatus.done;
      debugPrint('[TrackEntityMigration] 完成:$stats');
      if (stats.dropped > 0) {
        // 不是錯誤,記一筆評估上線後的影響範圍。
        reportError(
          StateError('TrackEntity 遷移丟棄對不到曲目的資料:$stats'),
          StackTrace.current,
          reason: 'TrackEntityMigration 統計',
        );
      }
    } catch (e, s) {
      // 失敗不寫 flag,之後曲庫重新掃描時再試。
      reportError(e, s, reason: 'TrackEntityMigration 失敗');
      state = TrackEntityMigrationStatus.deferred;
    }
  }

  /// 本機是否有任何可能帶 legacy id 的資料。新安裝全是空的,不必遷移。
  Future<bool> _hasLegacyData() async {
    Future<bool> any(TableInfo table) async =>
        (await (_db.selectOnly(table)
                  ..addColumns([table.rowId])
                  ..limit(1))
                .get())
            .isNotEmpty;

    if (await any(_db.legacyTrackFingerprints) ||
        await any(_db.legacyTrackCovers) ||
        await any(_db.trackLyrics) ||
        await any(_db.dailyTrackStats)) {
      return true;
    }
    final playlists = await _db.select(_db.playlists).get();
    if (playlists.any(
      (p) => p.trackIds.isNotEmpty || p.recentlyPlayed.isNotEmpty,
    )) {
      return true;
    }
    return ref.read(lyricsPendingSyncStoreProvider).isNotEmpty;
  }

  Future<_MigrationStats?> _migrate() async {
    // 1. 掃描曲庫:掃到的檔案算好 trackId(音檔全檔 SHA-256)並 upsert 成
    //    TrackEntity。第一次要讀全部檔案,期間由 TrackEntityMigrationGate
    //    顯示「更新音樂庫」進度。
    final scanned = await ref.read(musicLibrarySourceProvider).scan();

    // 曲庫掃到 0 首回 null(對不到任何 trackId,遷移沒有意義)。
    if (scanned.isEmpty) return null;

    final resolver = await _LegacyIdResolver.build(_db);
    final stats = _MigrationStats();

    // 遷移由 TrackEntityMigrationGate 擋在 UI 前、曲庫載入前跑完,
    // 全部改寫在同一個交易內,失敗就整個回復。
    await _db.transaction(() async {
      await _migrateCovers(resolver, stats);
      await _migrateLyrics(resolver, stats);
      await _migratePlaylists(resolver, stats);
      await _migrateStatistics(resolver, stats);
      await _db.delete(_db.legacyTrackCovers).go();
      await _db.delete(_db.legacyTrackFingerprints).go();
    });
    await ref
        .read(lyricsPendingSyncStoreProvider.notifier)
        .remapToTrackIds((trackId) => resolver.resolve(trackId).firstOrNull);
    await _deleteOrphanCoverFiles();

    // 讓下一次同步以新格式整份推送,覆蓋雲端舊格式資料。
    final backupState = ref.read(backupStateStoreProvider);
    if (stats.playlists > 0) backupState.markPlaylistModified();
    if (stats.lyrics > 0) backupState.markLyricsModified();
    if (stats.statistics > 0) backupState.markStatsModified();

    // 這些 provider 不走資料庫的 watch,遷移後作廢重讀。
    ref
      ..invalidate(statisticsControllerProvider)
      ..invalidate(trackLyricsProvider)
      ..invalidate(trackCoverProvider)
      ..invalidate(trackCoverColorProvider);
    return stats;
  }

  /// 舊版封面(以舊 sha1 trackId 關聯)→ TrackEntity.coverImagePath。
  Future<void> _migrateCovers(
    _LegacyIdResolver resolver,
    _MigrationStats stats,
  ) async {
    final tracks = _db.tracks;
    final covers = await (_db.select(
      _db.legacyTrackCovers,
    )..orderBy([(t) => OrderingTerm.asc(t.id)])).get();
    for (final cover in covers) {
      final trackId = resolver.resolve(cover.trackId).firstOrNull;
      final entities = trackId == null
          ? const <TrackEntity>[]
          : await (_db.select(tracks)
                  ..where((t) => t.trackId.equals(trackId))
                  ..orderBy([(t) => OrderingTerm.asc(t.id)]))
                .get();
      if (entities.isEmpty || entities.first.coverImagePath != null) {
        // 對不到曲目:圖檔留給 _deleteOrphanCoverFiles 一併清掉。
        stats.dropped++;
        continue;
      }
      // 封面以曲目身份為單位:同 trackId 的多個檔案共用。
      await (_db.update(
        tracks,
      )..where((t) => t.trackId.equals(trackId!))).write(
        TracksCompanion(
          coverImagePath: Value(cover.imagePath),
          coverColorValue: Value(cover.colorValue),
          updatedAt: Value(DateTime.now()),
        ),
      );
      stats.covers++;
    }
  }

  /// LyricsEntity 的 trackId 由舊 sha1 改寫成 SHA-256。一首一筆:同一個
  /// trackId 已有歌詞(先遷移到的那筆)時,後來的丟棄;對不到曲目的刪除。
  ///
  /// trackId 是唯一索引,逐筆就地改寫會在中途撞號,整表清空後重寫。
  Future<void> _migrateLyrics(
    _LegacyIdResolver resolver,
    _MigrationStats stats,
  ) async {
    final table = _db.trackLyrics;
    final all = await (_db.select(
      table,
    )..orderBy([(t) => OrderingTerm.asc(t.id)])).get();
    if (all.isEmpty) return;

    final kept = <LyricsEntity>[];
    final taken = <String>{};
    for (final lyrics in all) {
      final trackId = resolver.resolve(lyrics.trackId).firstOrNull;
      if (trackId == null || !taken.add(trackId)) {
        stats.dropped++;
        continue;
      }
      kept.add(lyrics..trackId = trackId);
      stats.lyrics++;
    }
    await _db.delete(table).go();
    await _db.batch(
      (batch) => batch.insertAll(table, [
        for (final lyrics in kept) lyrics.toCompanion(),
      ]),
    );
  }

  /// 播放清單的 trackIds 依原順序改寫;最近播放逐筆改寫。對不到的移除,
  /// 改寫後重複的只留第一個。
  Future<void> _migratePlaylists(
    _LegacyIdResolver resolver,
    _MigrationStats stats,
  ) async {
    final table = _db.playlists;
    for (final playlist in await _db.select(table).get()) {
      if (playlist.trackIds.isEmpty && playlist.recentlyPlayed.isEmpty) {
        continue;
      }

      final trackIds = <String>[];
      for (final legacy in playlist.trackIds) {
        final trackId = resolver.resolve(legacy).firstOrNull;
        if (trackId == null) {
          stats.dropped++;
        } else if (!trackIds.contains(trackId)) {
          trackIds.add(trackId);
        }
      }
      playlist.trackIds = trackIds;

      final recentlyPlayed = <RecentlyPlayedEntry>[];
      final seen = <String>{};
      for (final entry in playlist.recentlyPlayed) {
        final trackId = resolver.resolve(entry.trackId).firstOrNull;
        if (trackId == null) {
          stats.dropped++;
        } else if (seen.add(trackId)) {
          recentlyPlayed.add(
            RecentlyPlayedEntry()
              ..trackId = trackId
              ..playedAt = entry.playedAt,
          );
        }
      }
      playlist.recentlyPlayed = recentlyPlayed;
      await _db.update(table).replace(playlist.toCompanion());
      stats.playlists++;
    }
  }

  /// 每日統計的 trackId 改寫成 SHA-256。同一天兩筆對到同一個 trackId 時合併
  /// 次數與時長(一天一曲一筆,見 DailyTrackStatEntity.day);對不到的保留
  /// 原值(統計只用於加總使用量)。
  ///
  /// 直接讀寫資料表(在呼叫端的交易內),寫完由 [_migrate] invalidate
  /// statisticsControllerProvider 重讀。月總量(PeriodStatEntity)不分曲目,
  /// 合併後加總不變,不用動。
  Future<void> _migrateStatistics(
    _LegacyIdResolver resolver,
    _MigrationStats stats,
  ) async {
    final table = _db.dailyTrackStats;
    final days = await (_db.select(
      table,
    )..orderBy([(t) => OrderingTerm.asc(t.id)])).get();
    if (days.isEmpty) return;

    final merged = <(String, String), DailyTrackStatEntity>{};
    for (final d in days) {
      final trackId = resolver.resolve(d.trackId).firstOrNull ?? d.trackId;
      final existing = merged[(d.day, trackId)];
      if (existing != null) {
        existing
          ..playCount += d.playCount
          ..listenMs += d.listenMs;
        continue;
      }
      merged[(d.day, trackId)] = DailyTrackStatEntity()
        ..day = d.day
        ..trackId = trackId
        ..title = d.title
        ..playCount = d.playCount
        ..listenMs = d.listenMs;
    }
    await _db.delete(table).go();
    await _db.batch(
      (batch) => batch.insertAll(table, [
        for (final d in merged.values) d.toCompanion(),
      ]),
    );
    stats.statistics = days.length;
  }

  /// `covers/` 內沒有任何 TrackEntity 引用的圖檔(對不到曲目的舊封面、
  /// 一對多時沒分到的那份)一併刪除。
  Future<void> _deleteOrphanCoverFiles() async {
    try {
      final docs = await getApplicationDocumentsDirectory();
      final dir = Directory('${docs.path}/covers');
      if (!dir.existsSync()) return;
      final withCover = await (_db.select(
        _db.tracks,
      )..where((t) => t.coverImagePath.isNotNull())).get();
      final referenced = {for (final t in withCover) t.coverImagePath!};
      await for (final file in dir.list()) {
        if (file is File && !referenced.contains(file.path)) {
          await file.delete();
        }
      }
    } on FileSystemException catch (e) {
      // 刪不掉不影響遷移。
      debugPrint('[TrackEntityMigration] 清理封面圖檔失敗:$e');
    }
  }
}

/// 舊 trackId(sha1 內容指紋,即舊版指紋快取的 hash)→ 本機有
/// TrackEntity 的新 trackId(音檔全檔 SHA-256)清單。
///
/// 已經是 SHA-256 的值(本機已有該 trackId 的 TrackEntity)原樣回傳。
class _LegacyIdResolver {
  _LegacyIdResolver(this._byHash, this._known);

  /// 指紋 hash → trackId(同內容多份檔案只會對到一個 trackId)。
  final Map<String, List<String>> _byHash;

  /// 本機所有 TrackEntity 的 trackId。
  final Set<String> _known;

  static Future<_LegacyIdResolver> build(AppDatabase db) async {
    final tracks = await db.select(db.tracks).get();
    final byPath = {for (final t in tracks) t.path: t.trackId};

    // 指紋快取的 path 與掃描建立的 TrackEntity 以 path 對上;
    // 檔案已不存在(沒掃到)的不收。
    final fingerprints = await (db.select(
      db.legacyTrackFingerprints,
    )..orderBy([(t) => OrderingTerm.asc(t.id)])).get();
    final byHash = <String, List<String>>{};
    for (final f in fingerprints) {
      final trackId = byPath[f.path];
      if (trackId == null) continue;
      final trackIds = byHash.putIfAbsent(f.hash, () => []);
      if (!trackIds.contains(trackId)) trackIds.add(trackId);
    }
    return _LegacyIdResolver(byHash, {for (final t in tracks) t.trackId});
  }

  /// 對不到(含 MediaStore 數字 id 等不在指紋表的值)回空清單。
  List<String> resolve(String? legacyId) {
    if (legacyId == null) return const [];
    if (_known.contains(legacyId)) return [legacyId];
    return _byHash[legacyId] ?? const [];
  }
}

class _MigrationStats {
  int covers = 0;
  int lyrics = 0;
  int playlists = 0;
  int statistics = 0;
  int dropped = 0;

  @override
  String toString() =>
      'covers=$covers, lyrics=$lyrics, playlists=$playlists, '
      'statistics=$statistics, dropped=$dropped';
}

final trackEntityMigrationProvider =
    NotifierProvider<TrackEntityMigration, TrackEntityMigrationStatus>(
      TrackEntityMigration.new,
    );
