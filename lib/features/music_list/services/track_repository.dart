import 'dart:io';

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:seek_player/core/storage/app_database.dart';
import 'package:seek_player/core/storage/app_database_provider.dart';
import 'package:seek_player/core/storage/entity_companions.dart';
import 'package:seek_player/features/music_list/models/scanned_track.dart';
import 'package:seek_player/features/music_list/models/track_entity.dart';

/// `IN (...)` 一次帶的參數數量上限(SQLite 有變數數量限制,分批查)。
const _inChunkSize = 500;

/// 外部儲存空間的根目錄:內建儲存(`/storage/emulated/<user>`)或
/// SD 卡 / USB(`/storage/<volume>`)。
final _volumeRootPattern = RegExp(r'^/storage/(?:emulated/\d+|[^/]+)(?=/)');

/// [TrackEntity] 的資料庫 CRUD。寫入一律以 path upsert:讀出既有那筆、
/// 在上面改欄位再寫回,保留 id、[TrackEntity.addedAt] 與封面欄位。
///
/// 曲目身份是 trackId(音檔全檔 SHA-256);內容相同的多個檔案各一筆 entity、
/// 共用同一個 trackId。
class TrackRepository {
  TrackRepository(this._db);

  final AppDatabase _db;

  $TracksTable get _tracks => _db.tracks;

  Future<TrackEntity?> findByPath(String path) => (_db.select(
    _tracks,
  )..where((t) => t.path.equals(path))).getSingleOrNull();

  /// [trackId] 的所有 entity(內容相同的多個檔案)。
  Future<List<TrackEntity>> findAllByTrackId(String trackId) =>
      (_db.select(_tracks)
            ..where((t) => t.trackId.equals(trackId))
            ..orderBy([(t) => OrderingTerm.asc(t.id)]))
          .get();

  /// [trackId] 的代表 entity:優先取檔案目前存在的那筆;都不存在取第一筆;
  /// 沒有 entity 回 null。
  Future<TrackEntity?> findByTrackId(String trackId) async {
    final all = await findAllByTrackId(trackId);
    if (all.isEmpty) return null;
    for (final e in all) {
      if (File(e.path).existsSync()) return e;
    }
    return all.first;
  }

  /// [paths] 已存在的 entity(依 path 對照)。
  ///
  /// 呼叫端都是整個曲庫一起查(掃描),直接讀全表再篩,不逐批 `IN`。
  Future<Map<String, TrackEntity>> findAllByPath(Iterable<String> paths) async {
    final keys = paths.toSet();
    if (keys.isEmpty) return const {};
    final all = await _db.select(_tracks).get();
    return {
      for (final e in all)
        if (keys.contains(e.path)) e.path: e,
    };
  }

  /// 同一次掃描內重複的 path 只取第一筆。只寫入新增或欄位有變動的
  /// 曲目,沒變的不動([TrackEntity.updatedAt] 維持原值);全部在同一個
  /// transaction 內完成。
  Future<void> upsertAll(List<ScannedTrack> scanned) async {
    final unique = <String, ScannedTrack>{
      for (final s in scanned.reversed) s.path: s,
    };
    if (unique.isEmpty) return;
    await _db.transaction(() async {
      final existing = await findAllByPath(unique.keys);
      final now = DateTime.now();
      await _db.batch((batch) {
        for (final s in unique.values) {
          final old = existing[s.path];
          final merged = _merge(old, s, now);
          if (merged == null) continue;
          if (old == null) {
            batch.insert(_tracks, merged.toCompanion());
          } else {
            batch.replace(_tracks, merged.toCompanion());
          }
        }
      });
    });
  }

  /// 單筆 upsert(外部開啟 / 選檔比對),回傳寫入後的 entity。
  Future<TrackEntity> upsert(ScannedTrack scanned) {
    return _db.transaction(() async {
      final existing = await findByPath(scanned.path);
      final merged = _merge(existing, scanned, DateTime.now());
      if (merged == null) return existing!;
      if (existing == null) {
        merged.id = await _db.into(_tracks).insert(merged.toCompanion());
      } else {
        await _db.update(_tracks).replace(merged.toCompanion());
      }
      return merged;
    });
  }

  /// 刪除音檔已不存在的 entity,回傳被刪掉的那些(呼叫端據此清封面圖檔)。
  ///
  /// [keepPaths](本次掃描掃到的檔案)不檢查、一律保留。其餘逐筆看檔案
  /// 在不在;所在的儲存空間整個不見(SD 卡暫時卸載)時無法判斷檔案是否
  /// 真的被刪,保留不動,等裝回來後的掃描再決定。
  ///
  /// 歌詞 / 書籤 / 統計 / 播放清單成員以 trackId 關聯、不在 entity 上,
  /// 不受影響;掛在 entity 上的自訂封面與 [TrackEntity.addedAt] 會跟著消失。
  Future<List<TrackEntity>> deleteMissingFiles({
    Set<String> keepPaths = const {},
  }) async {
    final all = await _db.select(_tracks).get();
    final volumeMounted = <String, bool>{};
    final missing = <TrackEntity>[];
    for (final e in all) {
      if (keepPaths.contains(e.path)) continue;
      final volume = _volumeRoot(e.path);
      if (volume != null &&
          !(volumeMounted[volume] ??= await Directory(volume).exists())) {
        continue;
      }
      if (!await File(e.path).exists()) missing.add(e);
    }
    if (missing.isEmpty) return const [];
    final ids = [for (final e in missing) e.id];
    await _db.transaction(() async {
      for (var i = 0; i < ids.length; i += _inChunkSize) {
        final end = i + _inChunkSize < ids.length
            ? i + _inChunkSize
            : ids.length;
        await (_db.delete(
          _tracks,
        )..where((t) => t.id.isIn(ids.sublist(i, end)))).go();
      }
    });
    return missing;
  }

  /// [path] 所在的儲存空間根目錄(`/storage/emulated/0`、`/storage/XXXX-XXXX`);
  /// 不在 `/storage` 底下的回 null。
  static String? _volumeRoot(String path) =>
      _volumeRootPattern.firstMatch(path)?.group(0);

  /// [trackIds] 中「找得到 track」者:有對應的 [TrackEntity],且其中至少
  /// 一個檔案目前存在。只有 entity、檔案都已被刪除的視為找不到(下載同步
  /// 據此決定要不要存)。
  Future<Set<String>> availableTrackIds(Iterable<String> trackIds) async {
    final ids = trackIds.toSet().toList();
    if (ids.isEmpty) return const {};
    final available = <String>{};
    for (var i = 0; i < ids.length; i += _inChunkSize) {
      final end = i + _inChunkSize < ids.length ? i + _inChunkSize : ids.length;
      final chunk = ids.sublist(i, end);
      final entities = await (_db.select(
        _tracks,
      )..where((t) => t.trackId.isIn(chunk))).get();
      for (final e in entities) {
        if (File(e.path).existsSync()) available.add(e.trackId);
      }
    }
    return available;
  }

  /// 記錄 [trackId] 最近一次送對時的歌詞 SHA-256;沒有 entity 時不寫入。
  ///
  /// 不更新 [TrackEntity.updatedAt]:hash 只是本機快取,不算曲目資料變動,
  /// 不該觸發雲端同步。
  Future<void> setLyricsSha256(String trackId, String lyricsSha256) =>
      (_db.update(_tracks)..where((t) => t.trackId.equals(trackId))).write(
        TracksCompanion(lyricsSha256: Value(lyricsSha256)),
      );

  /// 新建或更新後的 entity;既有且所有欄位都沒變回 null(不需寫入)。
  static TrackEntity? _merge(
    TrackEntity? existing,
    ScannedTrack s,
    DateTime now,
  ) {
    if (existing != null &&
        existing.trackId == s.trackId &&
        existing.sizeBytes == s.sizeBytes &&
        existing.modifiedMs == s.modifiedMs &&
        existing.title == s.title &&
        existing.artist == s.artist &&
        existing.album == s.album &&
        existing.albumId == s.albumId &&
        existing.durationMs == s.durationMs) {
      return null;
    }
    final entity = existing ?? (TrackEntity()..addedAt = now);
    return entity
      ..path = s.path
      ..trackId = s.trackId
      ..sizeBytes = s.sizeBytes
      ..modifiedMs = s.modifiedMs
      ..title = s.title
      ..artist = s.artist
      ..album = s.album
      ..albumId = s.albumId
      ..durationMs = s.durationMs
      ..updatedAt = now;
  }
}

final trackRepositoryProvider = Provider<TrackRepository>(
  (ref) => TrackRepository(ref.watch(appDatabaseProvider)),
);
