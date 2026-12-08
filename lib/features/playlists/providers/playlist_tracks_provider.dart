import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:seek_player/features/bookmarks/providers/output_bookmark_items_provider.dart';
import 'package:seek_player/features/music_list/providers/music_library.dart';
import 'package:seek_player/features/music_list/models/track.dart';
import 'package:seek_player/features/output/providers/output_lyrics_tracks_provider.dart';
import 'package:seek_player/features/playlists/models/playlist_entity.dart';
import 'package:seek_player/features/playlists/providers/playlists_provider.dart';

/// 依 playlist id 把有序 trackId 解析成 [Track](回 music library 對齊)。
/// 來源檔已被移除 / 尚未掃描到的曲目會被略過,保留原順序。隨清單與音樂庫變動。
///
/// 「有歌詞」清單例外:內容不存在清單的 trackIds,而是即時取音樂庫中
/// 有歌詞的曲目(依歌詞加入時間新到舊),歌詞增刪時自動跟著變。
final playlistTracksProvider = Provider.family<List<Track>, int>((ref, id) {
  if (id == SystemPlaylistIds.withLyrics) {
    return ref.watch(outputLyricsTracksProvider);
  }
  // 「書籤」清單:有書籤的曲目(同曲多個書籤只算一首),依書籤新到舊。
  // 詳頁實際列的是逐個書籤(見 OutputBookmarksPage),這裡供搜尋等共用。
  if (id == SystemPlaylistIds.bookmarks) {
    final seen = <String>{};
    return [
      for (final item in ref.watch(outputBookmarkItemsProvider))
        if (seen.add(item.track.trackId)) item.track,
    ];
  }

  final playlists = ref.watch(playlistsProvider).valueOrNull ?? const [];
  final playlist = playlists.where((p) => p.id == id).firstOrNull;
  if (playlist == null) return const [];

  final library = ref.watch(musicLibraryProvider).valueOrNull ?? const [];
  final byId = {for (final t in library) t.trackId: t};
  return [
    for (final trackId in playlist.trackIds)
      if (byId[trackId] != null) byId[trackId]!,
  ];
});
