import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:seek_player/features/bookmarks/models/bookmark_entity.dart';
import 'package:seek_player/features/bookmarks/providers/bookmark_entities_provider.dart';

/// 單一曲目(trackId)的書籤,依時間點由前到後。
final trackBookmarksProvider = Provider.family<List<BookmarkEntity>, String>((
  ref,
  trackId,
) {
  final bookmarks = ref.watch(bookmarkEntitiesProvider).valueOrNull ?? const [];
  return [
    for (final bookmark in bookmarks)
      if (bookmark.trackId == trackId) bookmark,
  ]..sort((a, b) => a.positionMs.compareTo(b.positionMs));
});
