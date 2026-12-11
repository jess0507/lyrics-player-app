import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:seek_player/core/analytics/analytics_events.dart';
import 'package:seek_player/core/analytics/analytics_reporter.dart';
import 'package:seek_player/features/music_list/models/track.dart';
import 'package:seek_player/features/playlists/providers/playlists_provider.dart';
import 'package:seek_player/features/playlists/services/playlist_repository.dart';
import 'package:seek_player/l10n/app_localizations.dart';
import 'package:seek_player/shared/widgets/app_toast.dart';
import 'package:seek_player/shared/widgets/sheet_action_tile.dart';
import 'package:seek_player/gen/assets.gen.dart';

/// 曲目操作表單最上面的一列:一鍵把 [track] 加入「我的最愛」,已在裡面則改為移除。
/// 省去先開「加入播放清單」再點「我的最愛」的兩步。
///
/// 點選後會關閉所在的表單並跳出提示。「我的最愛」尚未載入,或目前就在
/// 「我的最愛」清單內([currentPlaylistId],已有「從清單移除」可用)時不顯示。
class FavoriteToggleTile extends ConsumerWidget {
  const FavoriteToggleTile({
    super.key,
    required this.track,
    required this.source,
    this.currentPlaylistId,
  });

  final Track track;
  final AnalyticsSource source;
  final int? currentPlaylistId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final favorites = (ref.watch(playlistsProvider).valueOrNull ?? const [])
        .where((p) => p.isFavorites)
        .firstOrNull;
    if (favorites == null || favorites.id == currentPlaylistId) {
      return const SizedBox.shrink();
    }
    final isFavorite = favorites.trackIds.contains(track.trackId);

    return SheetActionTile(
      svgIcon: isFavorite ? Assets.icon.heartFilled : Assets.icon.heart,
      label: isFavorite
          ? l10n.playlist_remove_from_favorites
          : l10n.playlist_add_to_favorites,
      onTap: () {
        logAnalyticsAction(
          isFavorite
              ? PlaylistAction.removeTrack
              : PlaylistAction.addToPlaylist,
          source: source,
        );
        final repository = ref.read(playlistRepositoryProvider);
        if (isFavorite) {
          repository.removeTrack(favorites.id, track.trackId);
        } else {
          repository.addTrack(favorites.id, track.trackId);
        }
        Navigator.of(context).pop();
        showAppToast(
          isFavorite
              ? l10n.playlist_removed(l10n.playlist_favorites)
              : l10n.playlist_added(l10n.playlist_favorites),
        );
      },
    );
  }
}
