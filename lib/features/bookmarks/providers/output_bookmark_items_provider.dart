import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:seek_player/features/bookmarks/models/bookmark_item.dart';
import 'package:seek_player/features/bookmarks/providers/bookmark_entities_provider.dart';
import 'package:seek_player/features/music_list/providers/music_library.dart';

/// 「產出 → 書籤」:音樂庫中曲目的書籤,依加入時間新到舊。
/// 對不到音樂庫(來源檔已移除 / 尚未掃描到)的略過。
final outputBookmarkItemsProvider = Provider<List<BookmarkItem>>((ref) {
  final tracks = ref.watch(musicLibraryProvider).valueOrNull ?? const [];
  final bookmarks = ref.watch(bookmarkEntitiesProvider).valueOrNull ?? const [];
  final byId = {for (final t in tracks) t.trackId: t};
  final sorted = [...bookmarks]
    ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  return [
    for (final bookmark in sorted)
      if (byId[bookmark.trackId] case final track?)
        BookmarkItem(bookmark: bookmark, track: track),
  ];
});
