import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:seek_player/features/music_list/models/track.dart';
import 'package:seek_player/features/music_list/models/track_query.dart';
import 'package:seek_player/features/playlists/providers/playlist_detail_query_provider.dart';
import 'package:seek_player/features/playlists/providers/playlist_sorted_tracks_provider.dart';

/// 播放清單詳細頁目前要顯示的曲目:排序後的清單(見
/// playlistSortedTracksProvider)再依頁內搜尋字(playlistDetailQueryProvider)
/// 過濾曲名 / 演出者。搜尋字為空時就是整份排序後的清單。輸入搜尋字只做過濾,
/// 不重新排序。
final playlistVisibleTracksProvider = Provider.autoDispose
    .family<List<Track>, int>((ref, playlistId) {
      final tracks = ref.watch(playlistSortedTracksProvider(playlistId));
      final query = ref
          .watch(playlistDetailQueryProvider(playlistId))
          .trim()
          .toLowerCase();
      if (query.isEmpty) return tracks;
      return [
        for (final t in tracks)
          if (t.matchesQuery(query)) t,
      ];
    });
