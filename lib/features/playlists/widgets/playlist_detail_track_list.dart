import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:seek_player/core/analytics/analytics_events.dart';
import 'package:seek_player/core/analytics/analytics_reporter.dart';
import 'package:seek_player/core/audio/audio_player_service.dart';
import 'package:seek_player/features/player/providers/playback_controller.dart';
import 'package:seek_player/features/playlists/providers/playlist_sorted_tracks_provider.dart';
import 'package:seek_player/features/playlists/providers/playlist_visible_recent_items_provider.dart';
import 'package:seek_player/features/playlists/providers/playlist_visible_tracks_provider.dart';
import 'package:seek_player/features/playlists/services/playlist_repository.dart';
import 'package:seek_player/features/playlists/widgets/playlist_track_actions_sheet.dart';
import 'package:seek_player/features/playlists/widgets/recently_played_track_list.dart';
import 'package:seek_player/l10n/app_localizations.dart';
import 'package:seek_player/shared/widgets/track_list_tile.dart';

/// 播放清單詳細頁的內容區:清單為空的說明、搜尋無結果,或曲目清單。
///
/// 排序與頁內搜尋過濾都在 provider 算好(playlistVisibleTracksProvider),
/// 這裡只負責畫;輸入搜尋字只重建這一塊,不重建頂欄。
class PlaylistDetailTrackList extends ConsumerWidget {
  const PlaylistDetailTrackList({
    super.key,
    required this.playlistId,
    required this.isRecentlyPlayed,
    required this.removable,
  });

  final int playlistId;

  /// 「最近播放」:依播放日期分組顯示(見 [RecentlyPlayedTrackList])。
  final bool isRecentlyPlayed;

  /// false 時,長按選單不提供「從清單移除」。
  final bool removable;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final hasTracks = ref.watch(
      playlistSortedTracksProvider(playlistId).select((t) => t.isNotEmpty),
    );
    final tracks = ref.watch(playlistVisibleTracksProvider(playlistId));
    if (!hasTracks) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Text(l10n.playlist_empty, textAlign: TextAlign.center),
        ),
      );
    }
    if (tracks.isEmpty) {
      return Center(child: Text(l10n.playlist_search_no_result));
    }
    if (isRecentlyPlayed) {
      return RecentlyPlayedTrackList(
        items: ref.watch(playlistVisibleRecentItemsProvider(playlistId)),
        onPlay: () =>
            ref.read(playlistRepositoryProvider).markPlayed(playlistId),
      );
    }

    final audio = ref.watch(audioPlayerServiceProvider);
    return ListView.builder(
      itemCount: tracks.length,
      itemBuilder: (context, index) {
        final track = tracks[index];
        return TrackListTile(
          key: ValueKey(track.trackId),
          track: track,
          audio: audio,
          highlightCurrent: true,
          onTap: () {
            logAnalyticsAction(
              PlaylistAction.playTrack,
              source: AnalyticsSource.playlistDetail,
            );
            ref.read(playlistRepositoryProvider).markPlayed(playlistId);
            ref.read(playbackControllerProvider).playTracksAt(tracks, index);
          },
          onLongPress: () => showPlaylistTrackActionsSheet(
            context,
            ref,
            track,
            playlistId: removable ? playlistId : null,
          ),
        );
      },
    );
  }
}
