import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:seek_player/core/backup/backup_state_store.dart';
import 'package:seek_player/core/storage/app_database.dart';
import 'package:seek_player/core/storage/app_database_provider.dart';
import 'package:seek_player/core/storage/entity_companions.dart';
import 'package:seek_player/core/storage/unsaved_id.dart';
import 'package:seek_player/features/bookmarks/models/bookmark_entity.dart';
import 'package:uuid/uuid.dart';

const _uuid = Uuid();

/// 書籤的資料庫 CRUD。每次使用者新增 / 刪除都 markBookmarkModified,標記
/// 待推;實際上傳由 SyncService 在啟動 / 回前景 / 立即同步時觸發。
class BookmarkRepository {
  BookmarkRepository(this._db, this._backupState);

  final AppDatabase _db;
  final BackupStateStore _backupState;

  $BookmarksTable get _bookmarks => _db.bookmarks;

  /// 監聽全部書籤(含初始值);排序交給衍生 provider。
  Stream<List<BookmarkEntity>> watchAll() => _db.select(_bookmarks).watch();

  /// 讀取全部書籤(雲端同步上傳快照 / 合併用)。
  Future<List<BookmarkEntity>> getAll() => _db.select(_bookmarks).get();

  /// 替還沒有 [BookmarkEntity.uuid] 的舊書籤補上(加欄位之前建立的)。
  /// 啟動時呼叫一次;都有了就不開寫入交易。不 markModified:存量書籤的
  /// 首次推送由 BookmarksSync.markExistingPending 補記。
  Future<void> ensureUuids() async {
    final missing = await (_db.select(
      _bookmarks,
    )..where((t) => t.uuid.equals(''))).get();
    if (missing.isEmpty) return;
    await _db.batch((batch) {
      for (final bookmark in missing) {
        batch.update(
          _bookmarks,
          BookmarksCompanion(uuid: Value(_uuid.v4())),
          where: (t) => t.id.equals(bookmark.id),
        );
      }
    });
  }

  /// 在 [trackId] 的 [position] 加一個書籤,回傳新 id。[note] 為註記,可不填。
  Future<int> add({
    required String trackId,
    required String title,
    required Duration position,
    String? note,
  }) async {
    final id = await _db
        .into(_bookmarks)
        .insert(
          (BookmarkEntity()
                ..uuid = _uuid.v4()
                ..trackId = trackId
                ..title = title
                ..positionMs = position.inMilliseconds
                ..note = note
                ..createdAt = DateTime.now())
              .toCompanion(),
        );
    _backupState.markBookmarkModified();
    return id;
  }

  Future<void> delete(int id) async {
    final deleted = await (_db.delete(
      _bookmarks,
    )..where((t) => t.id.equals(id))).go();
    if (deleted > 0) _backupState.markBookmarkModified();
  }

  /// 還原雲端書籤(整份覆寫本機);同 uuid 以後面那筆為準。
  /// 還原不算本機變更:不 markModified,避免還原後馬上又觸發上傳。
  ///
  /// id 只是本機列號,一律重新編號(外來的 id 不沿用)。
  Future<void> restoreFromRemote(List<BookmarkEntity> bookmarks) {
    final byUuid = {for (final b in bookmarks) b.uuid: b};
    for (final b in byUuid.values) {
      b.id = unsavedId;
    }
    return _db.transaction(() async {
      await _db.delete(_bookmarks).go();
      await _db.batch(
        (batch) => batch.insertAll(_bookmarks, [
          for (final b in byUuid.values) b.toCompanion(),
        ]),
      );
    });
  }
}

final bookmarkRepositoryProvider = Provider<BookmarkRepository>(
  (ref) => BookmarkRepository(
    ref.watch(appDatabaseProvider),
    ref.watch(backupStateStoreProvider),
  ),
);
