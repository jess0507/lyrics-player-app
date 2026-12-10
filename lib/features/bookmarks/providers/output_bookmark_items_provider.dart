import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:seek_player/features/bookmarks/models/bookmark_item.dart';
import 'package:seek_player/features/bookmarks/providers/bookmark_entities_provider.dart';
import 'package:seek_player/features/music_list/providers/tracks_by_id_provider.dart';

/// 「書籤」播放清單:音樂庫中曲目的書籤,依加入時間新到舊。
/// 對不到音樂庫(來源檔已移除 / 尚未掃描到)的略過。
final outputBookmarkItemsProvider = Provider<List<BookmarkItem>>((ref) {
  final byId = ref.watch(tracksByIdProvider);
  final bookmarks = ref.watch(bookmarkEntitiesProvider).valueOrNull ?? const [];
  final sorted = [...bookmarks]
    ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  return [
    for (final bookmark in sorted)
      if (byId[bookmark.trackId] case final track?)
        BookmarkItem(bookmark: bookmark, track: track),
  ];
});
