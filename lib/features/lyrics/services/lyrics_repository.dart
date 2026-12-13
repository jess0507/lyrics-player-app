import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:seek_player/core/backup/backup_state_store.dart';
import 'package:seek_player/core/storage/app_database.dart';
import 'package:seek_player/core/storage/app_database_provider.dart';
import 'package:seek_player/core/storage/entity_companions.dart';
import 'package:seek_player/features/lyrics/models/lyrics_entity.dart';

/// 歌詞的資料庫 CRUD。儲存原文,解析交給讀取端(parser)。
/// 每次使用者寫入都 markLyricsModified,標記待推;實際上傳由
/// GoogleDriveBackupService 在回前景 / 連結 Drive / 統計重設時觸發,寫入當下不觸發推送。
class LyricsRepository {
  LyricsRepository(this._db, this._backupState);

  final AppDatabase _db;
  final BackupStateStore _backupState;

  $TrackLyricsTable get _lyrics => _db.trackLyrics;

  /// 依 trackId 取歌詞;查無回 null。一首一筆(trackId 是唯一索引)。
  Future<LyricsEntity?> findByTrackId(String trackId) => (_db.select(
    _lyrics,
  )..where((t) => t.trackId.equals(trackId))).getSingleOrNull();

  /// 同 trackId 已有一筆時覆蓋它(沿用原本那列),確保一首一筆。
  Future<void> _put(LyricsEntity entity) {
    // 一律不帶 id:身份是 trackId,撞到唯一索引就更新既有那列。
    final row = entity.toCompanion().copyWith(id: const Value.absent());
    return _db
        .into(_lyrics)
        .insert(
          row,
          onConflict: DoUpdate((_) => row, target: [_lyrics.trackId]),
        );
  }

  Expression<bool> _hasContent($TrackLyricsTable t) =>
      t.content.equals('').not();

  /// 讀取全部**有內容**的歌詞(雲端同步 / 備份上傳快照用)。送出 AI
  /// 產生任務時建立的空內容 entity(只記 jobId)不算歌詞,不列入。
  Future<List<LyricsEntity>> getAll() =>
      (_db.select(_lyrics)..where(_hasContent)).get();

  /// 監聽全部**有內容**的歌詞(含初始值);規則同 [getAll]。
  Stream<List<LyricsEntity>> watchAllWithContent() =>
      (_db.select(_lyrics)..where(_hasContent)).watch();

  /// 送出後端歌詞任務時記下 [jobId]:已有歌詞(對時)只更新 jobId;還沒有
  /// 歌詞(AI 產生)就先建一筆空內容的 entity。不算使用者的歌詞變更,
  /// 不 markLyricsModified(空內容本來就不會被上傳)。
  Future<void> beginJob(
    String trackId, {
    required String jobId,
    required String title,
  }) => _db.transaction(() async {
    final entity =
        await findByTrackId(trackId) ??
        (LyricsEntity()
          ..trackId = trackId
          ..title = title
          ..format = LyricsFormat.lrc
          ..source = LyricsSource.generated
          ..content = ''
          ..addedAt = DateTime.now());
    entity.jobId = jobId;
    await _put(entity);
  });

  /// 任務結束(失敗 / 取消 / 未送出)時收尾:內容仍是空的就刪掉這筆,
  /// 有內容(對時失敗)就只清掉 jobId。
  Future<void> clearJob(String trackId) => _db.transaction(() async {
    final entity = await findByTrackId(trackId);
    if (entity == null) return;
    if (entity.content.isEmpty) {
      await (_db.delete(_lyrics)..where((t) => t.id.equals(entity.id))).go();
    } else if (entity.jobId != null) {
      entity.jobId = null;
      await _put(entity);
    }
  });

  /// upsert(同 trackId 覆蓋)。
  Future<void> save(LyricsEntity entity) async {
    await _put(entity);
    _backupState.markLyricsModified();
  }

  /// 移除某曲歌詞。
  Future<void> deleteByTrackId(String trackId) async {
    final deleted = await (_db.delete(
      _lyrics,
    )..where((t) => t.trackId.equals(trackId))).go();
    if (deleted > 0) _backupState.markLyricsModified();
  }

  /// 還原雲端備份(整份覆寫本機);清單內同 trackId 以後面那筆為準。
  /// 還原不算本機變更:不 markLyricsModified,避免還原後馬上又觸發上傳。
  Future<void> restoreFromRemote(List<LyricsEntity> entities) =>
      _db.transaction(() async {
        await _db.delete(_lyrics).go();
        final byTrackId = {for (final e in entities) e.trackId: e};
        for (final e in byTrackId.values) {
          await _put(e);
        }
      });
}

final lyricsRepositoryProvider = Provider<LyricsRepository>(
  (ref) => LyricsRepository(
    ref.watch(appDatabaseProvider),
    ref.watch(backupStateStoreProvider),
  ),
);
