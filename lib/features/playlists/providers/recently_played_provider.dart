import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:seek_player/features/music_list/providers/tracks_by_id_provider.dart';
import 'package:seek_player/features/music_list/models/track.dart';
import 'package:seek_player/features/playlists/providers/recently_played_entries_provider.dart';

/// 一筆已解析的最近播放紀錄:曲目 + 播放當下時間。
class RecentlyPlayedItem {
  const RecentlyPlayedItem({required this.track, required this.playedAt});

  final Track track;
  final DateTime playedAt;
}

/// 「最近播放」清單,依播放時間新到舊排序(來源已是此順序,見
/// [PlaylistRepository.recordRecentlyPlayed])。來源檔已被移除 / 尚未掃描到
/// 的曲目會被略過。只在播放紀錄或音樂庫變動時重算。
final recentlyPlayedProvider = Provider<List<RecentlyPlayedItem>>((ref) {
  final entries = ref.watch(recentlyPlayedEntriesProvider);
  if (entries.isEmpty) return const [];

  final byId = ref.watch(tracksByIdProvider);
  return [
    for (final entry in entries)
      if (byId[entry.trackId] case final track?)
        RecentlyPlayedItem(track: track, playedAt: entry.playedAt),
  ];
});
