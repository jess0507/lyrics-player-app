import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:seek_player/core/analytics/analytics_events.dart';
import 'package:seek_player/core/analytics/analytics_reporter.dart';
import 'package:seek_player/l10n/app_localizations.dart';
import 'package:seek_player/shared/widgets/app_toast.dart';
import 'package:seek_player/features/music_list/models/track.dart';
import 'package:seek_player/features/playlists/models/playlist_display_name.dart';
import 'package:seek_player/features/playlists/models/playlist_entity.dart';
import 'package:seek_player/features/playlists/services/playlist_repository.dart';
import 'package:seek_player/features/playlists/providers/playlists_provider.dart';
import 'package:seek_player/features/playlists/widgets/playlist_name_dialog.dart';
import 'package:seek_player/shared/widgets/sheet_action_tile.dart';
import 'package:seek_player/shared/widgets/sheet_header.dart';
import 'package:seek_player/gen/assets.gen.dart';

/// 顯示「加入播放清單」底部表單:列出所有清單(含「我的最愛」),點選即把
/// [track] 加入;已在清單內(打勾)的再點一次則移除。並提供「新增播放清單」入口。
Future<void> showAddToPlaylistSheet(
  BuildContext context,
  WidgetRef ref,
  Track track,
) {
  return showModalBottomSheet<void>(
    context: context,
    // 開在 root navigator:從螢幕最下面升起,蓋住底部導覽列與 mini player。
    useRootNavigator: true,
    showDragHandle: true,
    builder: (sheetContext) => _AddToPlaylistSheet(track: track),
  );
}

class _AddToPlaylistSheet extends ConsumerWidget {
  const _AddToPlaylistSheet({required this.track});

  final Track track;

  Future<void> _add(
    BuildContext context,
    WidgetRef ref,
    int playlistId,
    String displayName,
    bool alreadyIn,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final navigator = Navigator.of(context);
    final repository = ref.read(playlistRepositoryProvider);
    // 已在清單內就移除、不在就加入(不送清單名稱)。
    if (alreadyIn) {
      logAnalyticsAction(
        PlaylistAction.removeTrack,
        source: AnalyticsSource.addToPlaylistSheet,
      );
      await repository.removeTrack(playlistId, track.trackId);
    } else {
      logAnalyticsAction(PlaylistAction.addToPlaylist);
      await repository.addTrack(playlistId, track.trackId);
    }
    navigator.pop();
    showAppToast(
      alreadyIn
          ? l10n.playlist_removed(displayName)
          : l10n.playlist_added(displayName),
    );
  }

  Future<void> _createAndAdd(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    final name = await showPlaylistNameDialog(
      context,
      title: l10n.playlist_new,
    );
    if (name == null || !context.mounted) return;
    logAnalyticsAction(
      PlaylistAction.create,
      source: AnalyticsSource.addToPlaylistSheet,
    );
    final id = await ref.read(playlistRepositoryProvider).create(name);
    if (!context.mounted) return;
    await _add(context, ref, id, name, false);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    // 「最近播放」由播放行為、「有歌詞」由歌詞、「書籤」由書籤自動維護,
    // 不開放手動加入。
    final playlists = (ref.watch(playlistsProvider).valueOrNull ?? const [])
        .where((p) => !p.isRecentlyPlayed && !p.isWithLyrics && !p.isBookmarks)
        .toList();

    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SheetActionTile(
            icon: Icons.add_rounded,
            label: l10n.playlist_new,
            onTap: () => _createAndAdd(context, ref),
          ),
          const SheetDivider(),
          Flexible(
            child: ListView.builder(
              shrinkWrap: true,
              padding: const EdgeInsets.only(bottom: 16),
              itemCount: playlists.length,
              itemBuilder: (context, index) {
                final playlist = playlists[index];
                final displayName = playlistDisplayName(playlist, l10n);
                final alreadyIn = playlist.trackIds.contains(track.trackId);
                return SheetActionTile(
                  // 「我的最愛」用自訂的愛心 SVG,其餘清單用 Material 圖示。
                  icon: playlist.isFavorites ? null : Icons.queue_music_rounded,
                  svgIcon: playlist.isFavorites
                      ? Assets.icon.heartFilled
                      : null,
                  label: displayName,
                  // 已加入的清單比照排序表單的選中項:主題色 + 列尾打勾。
                  color: alreadyIn ? scheme.primary : null,
                  trailing: alreadyIn
                      ? Icon(Icons.check_rounded, color: scheme.primary)
                      : null,
                  onTap: () =>
                      _add(context, ref, playlist.id, displayName, alreadyIn),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
