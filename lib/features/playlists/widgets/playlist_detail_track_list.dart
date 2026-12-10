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
import 'package:seek_player/features/playlists/widgets/playlist_add_tracks_tile.dart';
import 'package:seek_player/features/playlists/widgets/playlist_track_actions_sheet.dart';
import 'package:seek_player/features/playlists/widgets/recently_played_track_list.dart';
import 'package:seek_player/l10n/app_localizations.dart';
import 'package:seek_player/shared/widgets/track_list_tile.dart';

/// 播放清單詳細頁的內容區:清單為空的說明、搜尋無結果,或曲目清單。
/// 可增加項目的清單([onAddTracks] 不為 null)在最後一首下方多一列
/// 「新增歌曲」(見 [PlaylistAddTracksTile]);清單為空時只顯示這一列。
///
/// 排序與頁內搜尋過濾都在 provider 算好(playlistVisibleTracksProvider),
/// 這裡只負責畫;輸入搜尋字只重建這一塊,不重建頂欄。
class PlaylistDetailTrackList extends ConsumerWidget {
  const PlaylistDetailTrackList({
    super.key,
    required this.playlistId,
    required this.isRecentlyPlayed,
    required this.removable,
    this.onAddTracks,
  });

  final int playlistId;

  /// 「最近播放」:依播放日期分組顯示(見 [RecentlyPlayedTrackList])。
  final bool isRecentlyPlayed;

  /// false 時,長按選單不提供「從清單移除」。
  final bool removable;

  /// 點「新增歌曲」列時呼叫;null(最近播放 / 有歌詞等不可增加項目的清單)
  /// 時不顯示該列。
  final VoidCallback? onAddTracks;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final hasTracks = ref.watch(
      playlistSortedTracksProvider(playlistId).select((t) => t.isNotEmpty),
    );
    final tracks = ref.watch(playlistVisibleTracksProvider(playlistId));
    final onAddTracks = this.onAddTracks;
    final addTile = onAddTracks == null
        ? null
        : PlaylistAddTracksTile(
            label: l10n.playlist_add_tracks,
            onTap: onAddTracks,
          );
    if (!hasTracks) {
      // 可增加項目的空清單:只放「新增歌曲」一列,取代置中的說明文字。
      if (addTile != null) return ListView(children: [addTile]);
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
      // 最後一首下方多一列「新增歌曲」。
      itemCount: tracks.length + (addTile == null ? 0 : 1),
      itemBuilder: (context, index) {
        if (index == tracks.length) return addTile!;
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
