import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:seek_player/features/bookmarks/providers/output_bookmark_items_provider.dart';
import 'package:seek_player/features/playlists/models/playlist_entity.dart';
import 'package:seek_player/features/playlists/models/playlist_preview.dart';
import 'package:seek_player/features/playlists/providers/playlist_info_provider.dart';
import 'package:seek_player/features/playlists/providers/playlist_tracks_provider.dart';
import 'package:seek_player/features/playlists/providers/recently_played_provider.dart';

/// 卡片預覽的曲名數量上限。
const kPlaylistPreviewTitleCount = 2;

/// 單一播放清單的項目數與前 [kPlaylistPreviewTitleCount] 首曲名
/// (播放清單卡片、搜尋結果的清單卡片用)。
///
/// 只算 music library 找得到的曲目(來源檔已移除 / 尚未掃描到的略過),
/// 與詳細頁實際顯示的清單一致。「最近播放」取自播放紀錄;「書籤」列的是
/// 逐個書籤(同一首曲目可有多個),數量也是書籤個數。
final playlistPreviewProvider = Provider.autoDispose
    .family<PlaylistPreview, int>((ref, playlistId) {
      final isRecentlyPlayed = ref.watch(
        playlistInfoProvider(
          playlistId,
        ).select((info) => info?.isRecentlyPlayed ?? false),
      );
      final Iterable<String> titles;
      final int count;
      if (isRecentlyPlayed) {
        final items = ref.watch(recentlyPlayedProvider);
        count = items.length;
        titles = items.map((item) => item.track.title);
      } else if (playlistId == SystemPlaylistIds.bookmarks) {
        final items = ref.watch(outputBookmarkItemsProvider);
        count = items.length;
        titles = items.map((item) => item.track.title);
      } else {
        final tracks = ref.watch(playlistTracksProvider(playlistId));
        count = tracks.length;
        titles = tracks.map((track) => track.title);
      }
      return (
        count: count,
        titles: titles.take(kPlaylistPreviewTitleCount).toList(),
      );
    });
