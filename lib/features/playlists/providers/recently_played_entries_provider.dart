import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:seek_player/features/playlists/models/playlist_entity.dart';
import 'package:seek_player/features/playlists/providers/playlists_provider.dart';

/// 「最近播放」清單記下的原始紀錄(trackId + 播放時間,新到舊)。
/// 比對內容,只有紀錄真的變了才往下通知;其他清單的變動不會觸發重算。
class RecentlyPlayedEntries extends Notifier<List<RecentlyPlayedEntry>> {
  @override
  List<RecentlyPlayedEntry> build() {
    final playlists = ref.watch(playlistsProvider).valueOrNull ?? const [];
    return playlists
            .where((p) => p.isRecentlyPlayed)
            .firstOrNull
            ?.recentlyPlayed ??
        const [];
  }

  @override
  bool updateShouldNotify(
    List<RecentlyPlayedEntry> previous,
    List<RecentlyPlayedEntry> next,
  ) {
    if (previous.length != next.length) return true;
    for (var i = 0; i < next.length; i++) {
      if (previous[i].trackId != next[i].trackId ||
          previous[i].playedAt != next[i].playedAt) {
        return true;
      }
    }
    return false;
  }
}

final recentlyPlayedEntriesProvider =
    NotifierProvider<RecentlyPlayedEntries, List<RecentlyPlayedEntry>>(
      RecentlyPlayedEntries.new,
    );
