import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar_community/isar.dart';
import 'package:seek_player/core/backup/backup_state_store.dart';
import 'package:seek_player/core/storage/isar_service.dart';
import 'package:seek_player/features/bookmarks/models/bookmark_entity.dart';
import 'package:uuid/uuid.dart';

const _uuid = Uuid();

/// 書籤的 Isar CRUD。每次使用者新增 / 刪除都 markBookmarkModified,標記
/// 待推;實際上傳由 SyncService 在啟動 / 回前景 / 立即同步時觸發。
///
/// 交易一律用 writeTxnSync:統計在播放時每 5 秒 writeTxnSync 取樣,
/// 同一個 isolate 混用 async 交易會撞上(理由同 PlaylistRepository)。
class BookmarkRepository {
  BookmarkRepository(this._isar, this._backupState);

  final Isar _isar;
  final BackupStateStore _backupState;

  IsarCollection<BookmarkEntity> get _col => _isar.bookmarkEntitys;

  /// 監聽全部書籤(含初始值);排序交給衍生 provider。
  Stream<List<BookmarkEntity>> watchAll() =>
      _col.where().watch(fireImmediately: true);

  /// 同步讀取全部書籤(雲端同步上傳快照 / 合併用)。
  List<BookmarkEntity> getAllSync() => _col.where().findAllSync();

  /// 替還沒有 [BookmarkEntity.uuid] 的舊書籤補上(加欄位之前建立的)。
  /// 啟動時呼叫一次;都有了就不開寫入交易。不 markModified:存量書籤的
  /// 首次推送由 BookmarksSync.markExistingPending 補記。
  void ensureUuids() {
    final missing = _col.where().uuidEqualTo('').findAllSync();
    if (missing.isEmpty) return;
    for (final bookmark in missing) {
      bookmark.uuid = _uuid.v4();
    }
    _isar.writeTxnSync(() => _col.putAllSync(missing));
  }

  /// 在 [trackId] 的 [position] 加一個書籤,回傳新 id。[note] 為註記,可不填。
  int add({
    required String trackId,
    required String title,
    required Duration position,
    String? note,
  }) {
    final id = _isar.writeTxnSync(
      () => _col.putSync(
        BookmarkEntity()
          ..uuid = _uuid.v4()
          ..trackId = trackId
          ..title = title
          ..positionMs = position.inMilliseconds
          ..note = note
          ..createdAt = DateTime.now(),
      ),
    );
    _backupState.markBookmarkModified();
    return id;
  }

  void delete(int id) {
    final deleted = _isar.writeTxnSync(() => _col.deleteSync(id));
    if (deleted) _backupState.markBookmarkModified();
  }

  /// 還原雲端書籤(整份覆寫本機);同 uuid 以後面那筆為準。
  /// 還原不算本機變更:不 markModified,避免還原後馬上又觸發上傳。
  ///
  /// Isar id 只是本機列號,一律重新編號:清空後混用外來 / 沿用的 id 與
  /// autoIncrement,有撞號互相覆寫的風險(見 PlaylistRepository.create)。
  void restoreFromRemote(List<BookmarkEntity> bookmarks) {
    final byUuid = {for (final b in bookmarks) b.uuid: b};
    for (final b in byUuid.values) {
      b.id = Isar.autoIncrement;
    }
    _isar.writeTxnSync(() {
      _col.clearSync();
      _col.putAllSync(byUuid.values.toList());
    });
  }
}

final bookmarkRepositoryProvider = Provider<BookmarkRepository>(
  (ref) => BookmarkRepository(
    ref.watch(isarProvider),
    ref.watch(backupStateStoreProvider),
  ),
);
