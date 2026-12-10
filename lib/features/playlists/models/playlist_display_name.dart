import 'package:seek_player/l10n/app_localizations.dart';
import 'package:seek_player/features/playlists/models/playlist_entity.dart';
import 'package:seek_player/features/playlists/models/playlist_info.dart';

/// 清單顯示名稱:我的最愛 / 最近播放 / 有歌詞 / 書籤永遠顯示在地化字串(忽略 DB 內存的
/// fallback 名),其餘用使用者命名。
String playlistDisplayName(PlaylistEntity playlist, AppLocalizations l10n) {
  if (playlist.isFavorites) return l10n.playlist_favorites;
  if (playlist.isRecentlyPlayed) return l10n.playlist_recently_played;
  if (playlist.isWithLyrics) return l10n.playlist_with_lyrics;
  if (playlist.isBookmarks) return l10n.output_bookmarks;
  return playlist.name;
}

/// 同 [playlistDisplayName],以 [PlaylistInfo] 為來源。
String playlistInfoDisplayName(PlaylistInfo info, AppLocalizations l10n) {
  if (info.isFavorites) return l10n.playlist_favorites;
  if (info.isRecentlyPlayed) return l10n.playlist_recently_played;
  if (info.isWithLyrics) return l10n.playlist_with_lyrics;
  if (info.isBookmarks) return l10n.output_bookmarks;
  return info.name;
}
