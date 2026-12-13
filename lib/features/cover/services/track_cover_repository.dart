import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:seek_player/core/storage/app_database.dart';
import 'package:seek_player/core/storage/app_database_provider.dart';
import 'package:seek_player/features/music_list/models/track_entity.dart';

/// 自訂封面的資料庫讀寫,存在 [TrackEntity.coverImagePath] /
/// [TrackEntity.coverColorValue]。只存圖檔路徑,圖檔本體由 service 管理。
///
/// 封面掛在 TrackEntity 上:沒有 entity 的曲目(外部開啟、還原不出實體
/// 路徑的暫時曲目)無法設定封面。
class TrackCoverRepository {
  TrackCoverRepository(this._db);

  final AppDatabase _db;

  $TracksTable get _tracks => _db.tracks;

  /// 依 trackId 取有自訂封面的 entity;沒有 entity 或沒有封面回 null。
  /// 封面以曲目身份為單位:同 trackId 的多個檔案共用同一張封面。
  Future<TrackEntity?> findByTrackId(String trackId) =>
      (_db.select(_tracks)
            ..where(
              (t) => t.trackId.equals(trackId) & t.coverImagePath.isNotNull(),
            )
            ..orderBy([(t) => OrderingTerm.asc(t.id)])
            ..limit(1))
          .getSingleOrNull();

  /// 所有自訂封面的圖檔路徑(trackId → 路徑),一次查完;整個佇列要
  /// 一起解析封面時用,避免逐首查詢。
  Future<Map<String, String>> coverPathsByTrackId() async {
    final withCover =
        await (_db.select(_tracks)
              ..where((t) => t.coverImagePath.isNotNull())
              ..orderBy([(t) => OrderingTerm.asc(t.id)]))
            .get();
    final paths = <String, String>{};
    for (final e in withCover) {
      paths.putIfAbsent(e.trackId, () => e.coverImagePath!);
    }
    return paths;
  }

  /// 取所有有封面但尚未快取主色的曲目,供載入音樂後背景補算。
  Future<List<TrackEntity>> findMissingColor() =>
      (_db.select(_tracks)..where(
            (t) => t.coverImagePath.isNotNull() & t.coverColorValue.isNull(),
          ))
          .get();

  /// 設定封面;沒有 entity 時不寫入並回 false。
  Future<bool> setCover(
    String trackId, {
    required String imagePath,
    int? colorValue,
  }) => _update(
    trackId,
    TracksCompanion(
      coverImagePath: Value(imagePath),
      coverColorValue: Value(colorValue),
    ),
  );

  /// 寫回封面主色(既有封面不變)。
  Future<void> setColor(String trackId, int colorValue) =>
      _update(trackId, TracksCompanion(coverColorValue: Value(colorValue)));

  /// 移除某曲封面紀錄。
  Future<void> clearCover(String trackId) => _update(
    trackId,
    const TracksCompanion(
      coverImagePath: Value(null),
      coverColorValue: Value(null),
    ),
  );

  /// 同 trackId 的所有 entity 一起更新;沒有 entity 回 false。
  Future<bool> _update(String trackId, TracksCompanion changes) async {
    final updated =
        await (_db.update(_tracks)..where((t) => t.trackId.equals(trackId)))
            .write(changes.copyWith(updatedAt: Value(DateTime.now())));
    return updated > 0;
  }
}

final trackCoverRepositoryProvider = Provider<TrackCoverRepository>(
  (ref) => TrackCoverRepository(ref.watch(appDatabaseProvider)),
);
