import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:seek_player/features/music_list/models/track.dart';
import 'package:seek_player/features/playlists/providers/playlist_tracks_provider.dart';
import 'package:seek_player/features/playlists/providers/playlists_provider.dart';
import 'package:seek_player/features/playlists/providers/recently_played_provider.dart';
import 'package:seek_player/features/tools/models/track_sort.dart';
import 'package:seek_player/features/tools/providers/track_file_stats_provider.dart';
import 'package:seek_player/features/tools/providers/track_play_stats_provider.dart';

/// 播放清單詳細頁的全部曲目,已依該清單記下的排序排好(每個清單各自一份,
/// 隨播放清單同步)。沒有紀錄時維持清單順序;「最近播放」固定依播放時間
/// 新到舊,不套用排序。只在清單內容、排序設定、檔案 stat 或播放紀錄變動時重算。
final playlistSortedTracksProvider = Provider.autoDispose
    .family<List<Track>, int>((ref, playlistId) {
      // 只取會影響結果的欄位:清單的其他變動(例如最近播放時間)不觸發重排。
      final config = ref.watch(
        playlistsProvider.select((playlists) {
          final playlist = (playlists.valueOrNull ?? const [])
              .where((p) => p.id == playlistId)
              .firstOrNull;
          if (playlist == null) return null;
          final sort = playlist.sort;
          return (
            isRecentlyPlayed: playlist.isRecentlyPlayed,
            field: sort.field,
            descending: sort.descending,
          );
        }),
      );
      if (config?.isRecentlyPlayed ?? false) {
        return [
          for (final item in ref.watch(recentlyPlayedProvider)) item.track,
        ];
      }
      final tracks = ref.watch(playlistTracksProvider(playlistId));
      if (config == null || config.field == TrackSortField.custom) {
        return tracks;
      }
      final stats =
          ref.watch(trackFileStatsProvider.select((s) => s.valueOrNull)) ??
          const {};
      final plays = ref.watch(trackPlayStatsProvider);
      return TrackSort(
        field: config.field,
        descending: config.descending,
      ).apply(tracks, stats, plays);
    });
