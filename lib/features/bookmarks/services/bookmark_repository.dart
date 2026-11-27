import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar_community/isar.dart';
import 'package:seek_player/core/storage/isar_service.dart';
import 'package:seek_player/features/bookmarks/models/bookmark_entity.dart';

/// 書籤的 Isar CRUD。
///
/// 交易一律用 writeTxnSync:統計在播放時每 5 秒 writeTxnSync 取樣,
/// 同一個 isolate 混用 async 交易會撞上(理由同 PlaylistRepository)。
class BookmarkRepository {
  BookmarkRepository(this._isar);

  final Isar _isar;

  IsarCollection<BookmarkEntity> get _col => _isar.bookmarkEntitys;

  /// 監聽全部書籤(含初始值);排序交給衍生 provider。
  Stream<List<BookmarkEntity>> watchAll() =>
      _col.where().watch(fireImmediately: true);

  /// 在 [trackId] 的 [position] 加一個書籤,回傳新 id。[note] 為註記,可不填。
  int add({
    required String trackId,
    required String title,
    required Duration position,
    String? note,
  }) => _isar.writeTxnSync(
    () => _col.putSync(
      BookmarkEntity()
        ..trackId = trackId
        ..title = title
        ..positionMs = position.inMilliseconds
        ..note = note
        ..createdAt = DateTime.now(),
    ),
  );

  void delete(int id) => _isar.writeTxnSync(() => _col.deleteSync(id));
}

final bookmarkRepositoryProvider = Provider<BookmarkRepository>(
  (ref) => BookmarkRepository(ref.watch(isarProvider)),
);
