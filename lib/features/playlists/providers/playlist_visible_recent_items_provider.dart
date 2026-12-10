import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:seek_player/features/playlists/providers/playlist_visible_tracks_provider.dart';
import 'package:seek_player/features/playlists/providers/recently_played_provider.dart';

/// 「最近播放」詳細頁目前要顯示的播放紀錄:把頁內搜尋過濾後的曲目
/// (playlistVisibleTracksProvider)對回播放紀錄,維持播放時間新到舊。
final playlistVisibleRecentItemsProvider = Provider.autoDispose
    .family<List<RecentlyPlayedItem>, int>((ref, playlistId) {
      final tracks = ref.watch(playlistVisibleTracksProvider(playlistId));
      // 同曲重播會移到最前面,trackId 在最近播放中唯一。
      final byId = {
        for (final item in ref.watch(recentlyPlayedProvider))
          item.track.trackId: item,
      };
      return [for (final t in tracks) ?byId[t.trackId]];
    });
