import 'package:flutter/material.dart';
import 'package:seek_player/features/playlists/models/playlist_entity.dart';
import 'package:seek_player/gen/assets.gen.dart';
import 'package:seek_player/shared/widgets/svg_icon.dart';

/// 系統清單(我的最愛、最近播放、有歌詞、書籤)縮圖裡標示類型的圖示;
/// 使用者清單沒有專屬圖示,回傳 null。
Widget? playlistTypeIcon(PlaylistEntity playlist, ColorScheme scheme) {
  if (playlist.isFavorites) {
    return SvgIcon(
      Assets.icon.heartFilled,
      color: scheme.error.withValues(alpha: 0.6),
    );
  }
  if (playlist.isRecentlyPlayed) return SvgIcon(Assets.icon.clock);
  if (playlist.isWithLyrics) return SvgIcon(Assets.icon.appLogoSvg);
  if (playlist.isBookmarks) return const Icon(Icons.bookmarks_rounded);
  return null;
}
