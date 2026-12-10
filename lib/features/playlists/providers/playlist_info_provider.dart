import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:seek_player/features/playlists/models/playlist_entity.dart';
import 'package:seek_player/features/playlists/models/playlist_info.dart';
import 'package:seek_player/features/playlists/providers/playlists_provider.dart';

/// 單一播放清單的名稱與類型;清單不存在(尚未載入 / 已刪除)時為 null。
/// 只在名稱或類型改變時通知:加入 / 移除曲目、換歌記最近播放等變動
/// 不會讓只看標題與類型的畫面(詳細頁頂欄、搜尋頁)重建。
final playlistInfoProvider = Provider.autoDispose.family<PlaylistInfo?, int>((
  ref,
  playlistId,
) {
  final playlists = ref.watch(playlistsProvider).valueOrNull ?? const [];
  final playlist = playlists.where((p) => p.id == playlistId).firstOrNull;
  if (playlist == null) return null;
  return (
    name: playlist.name,
    isFavorites: playlist.isFavorites,
    isRecentlyPlayed: playlist.isRecentlyPlayed,
    isWithLyrics: playlist.isWithLyrics,
    isBookmarks: playlist.isBookmarks,
  );
});
