import 'package:seek_player/features/bookmarks/models/bookmark_entity.dart';
import 'package:seek_player/features/music_list/models/track.dart';

/// 「產出 → 書籤」的一列:書籤與其曲目。
class BookmarkItem {
  const BookmarkItem({required this.bookmark, required this.track});

  final BookmarkEntity bookmark;
  final Track track;
}
