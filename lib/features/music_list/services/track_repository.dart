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
