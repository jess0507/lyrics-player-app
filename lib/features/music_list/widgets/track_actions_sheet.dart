import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:seek_player/core/analytics/analytics_events.dart';
import 'package:seek_player/core/analytics/analytics_reporter.dart';

import 'package:seek_player/l10n/app_localizations.dart';
import 'package:seek_player/features/playlists/widgets/add_to_playlist_sheet.dart';
import 'package:seek_player/features/playlists/widgets/favorite_toggle_tile.dart';
import 'package:seek_player/features/music_list/models/track.dart';
import 'package:seek_player/features/music_list/widgets/track_info_dialog.dart';
import 'package:seek_player/shared/widgets/track_sheet_header.dart';
import 'package:seek_player/shared/widgets/sheet_action_tile.dart';

/// 顯示曲目操作底部表單:最上方是封面與曲名,下方是加入 / 移出我的最愛、
/// 加入播放清單、檢視曲目資訊。
Future<void> showTrackActionsSheet(
  BuildContext context,
  WidgetRef ref,
  Track track,
) {
  return showModalBottomSheet<void>(
    context: context,
    // 開在 root navigator:從螢幕最下面升起,蓋住底部導覽列與 mini player。
    useRootNavigator: true,
    showDragHandle: true,
    builder: (sheetContext) =>
        SafeArea(child: _TrackActionsSheet(track: track)),
  );
}

class _TrackActionsSheet extends ConsumerWidget {
  const _TrackActionsSheet({required this.track});

  final Track track;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        TrackSheetHeader(track: track),
        FavoriteToggleTile(
          track: track,
          source: AnalyticsSource.trackActionsSheet,
        ),
        SheetActionTile(
          icon: Icons.playlist_add_rounded,
          label: l10n.playlist_add_to,
          onTap: () {
            logAnalyticsAction(
              LibraryAction.addToPlaylistOpen,
              source: AnalyticsSource.trackActionsSheet,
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
              LibraryAction.trackInfo,
              source: AnalyticsSource.trackActionsSheet,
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
