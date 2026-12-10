import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:seek_player/core/analytics/analytics_events.dart';
import 'package:seek_player/core/analytics/analytics_reporter.dart';
import 'package:seek_player/l10n/app_localizations.dart';
import 'package:seek_player/features/music_list/models/track.dart';
import 'package:seek_player/features/music_list/widgets/track_info_dialog.dart';
import 'package:seek_player/features/playlists/services/playlist_repository.dart';
import 'package:seek_player/features/playlists/widgets/add_to_playlist_sheet.dart';
import 'package:seek_player/features/playlists/widgets/favorite_toggle_tile.dart';
import 'package:seek_player/shared/widgets/track_sheet_header.dart';
import 'package:seek_player/shared/widgets/sheet_action_tile.dart';

/// 播放清單內某曲目的操作底部表單:最上方是封面與曲名,下方是加入 / 移出我的最愛
/// (本清單就是我的最愛時不顯示)、從本清單移除、加入其他播放清單、檢視曲目資訊。
/// [playlistId] 為 null 時(例如「最近播放」等系統清單)不顯示移除選項。
Future<void> showPlaylistTrackActionsSheet(
  BuildContext context,
  WidgetRef ref,
  Track track, {
  int? playlistId,
}) {
  return showModalBottomSheet<void>(
    context: context,
    // 開在 root navigator:從螢幕最下面升起,蓋住底部導覽列與 mini player。
    useRootNavigator: true,
    showDragHandle: true,
    builder: (sheetContext) => SafeArea(
      child: _PlaylistTrackActionsSheet(playlistId: playlistId, track: track),
    ),
  );
}

class _PlaylistTrackActionsSheet extends ConsumerWidget {
  const _PlaylistTrackActionsSheet({this.playlistId, required this.track});

  final int? playlistId;
  final Track track;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        TrackSheetHeader(track: track),
        FavoriteToggleTile(
          track: track,
          source: AnalyticsSource.playlistTrackActionsSheet,
          currentPlaylistId: playlistId,
        ),
        if (playlistId case final playlistId?)
          SheetActionTile(
            icon: Icons.remove_circle_outline_rounded,
            label: l10n.playlist_remove_track,
            color: scheme.error,
            onTap: () {
              logAnalyticsAction(
                PlaylistAction.removeTrack,
                source: AnalyticsSource.playlistTrackActionsSheet,
              );
              Navigator.of(context).pop();
              ref
                  .read(playlistRepositoryProvider)
                  .removeTrack(playlistId, track.trackId);
            },
          ),
        SheetActionTile(
          icon: Icons.playlist_add_rounded,
          label: l10n.playlist_add_to,
          onTap: () {
            logAnalyticsAction(
              PlaylistAction.addToPlaylistOpen,
              source: AnalyticsSource.playlistTrackActionsSheet,
            );
            Navigator.of(context).pop();
            showAddToPlaylistSheet(context, ref, track);
          },
        ),
        SheetActionTile(
          icon: Icons.info_outline_rounded,
          label: l10n.music_track_info,
          onTap: () {
            logAnalyticsAction(
              PlaylistAction.trackInfo,
              source: AnalyticsSource.playlistTrackActionsSheet,
            );
            Navigator.of(context).pop();
            showTrackInfoDialog(context, track);
          },
        ),
        // 底部留白比照排序表單。
        const SizedBox(height: 16),
      ],
    );
  }
}
