import 'dart:async';

import 'package:seek_player/features/bookmarks/models/bookmark_entity.dart';
import 'package:seek_player/features/bookmarks/services/bookmark_repository.dart';

/// 測試用書籤 repository:書籤放在記憶體,不開資料庫。寫入後整份重新送出,
/// 畫面跟著更新;測試可用 [all] 檢查寫入後的內容。
/// 沒實作到的成員被呼叫時直接丟錯,提醒補上。
class FakeBookmarkRepository implements BookmarkRepository {
  FakeBookmarkRepository([Iterable<BookmarkEntity> initial = const []])
    : _bookmarks = [...initial];

  final List<BookmarkEntity> _bookmarks;
  final _changes = StreamController<void>.broadcast();

  /// 目前全部書籤(依加入的順序)。
  List<BookmarkEntity> get all => [..._bookmarks];

  void _notify() => _changes.add(null);

  @override
  Stream<List<BookmarkEntity>> watchAll() => Stream.multi((controller) {
    controller.add(all);
    final sub = _changes.stream.listen((_) => controller.add(all));
    controller.onCancel = sub.cancel;
  });

  @override
  Future<List<BookmarkEntity>> getAll() async => all;

  @override
  Future<int> add({
    required String trackId,
    required String title,
    required Duration position,
    String? note,
  }) async {
    final id = _bookmarks.fold<int>(0, (max, b) => b.id > max ? b.id : max) + 1;
    _bookmarks.add(
      BookmarkEntity()
        ..id = id
        ..uuid = 'uuid-$id'
        ..trackId = trackId
        ..title = title
        ..positionMs = position.inMilliseconds
        ..note = note
        ..createdAt = DateTime.now(),
    );
    _notify();
    return id;
  }

  @override
  Future<void> delete(int id) async {
    final before = _bookmarks.length;
    _bookmarks.removeWhere((b) => b.id == id);
    if (_bookmarks.length != before) _notify();
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => throw UnimplementedError(
    'FakeBookmarkRepository 尚未實作 ${invocation.memberName}',
  );
}
