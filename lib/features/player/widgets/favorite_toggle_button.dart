import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:seek_player/core/analytics/analytics_events.dart';
import 'package:seek_player/core/analytics/analytics_reporter.dart';
import 'package:seek_player/features/playlists/providers/playlists_provider.dart';
import 'package:seek_player/features/playlists/services/playlist_repository.dart';
import 'package:seek_player/gen/assets.gen.dart';
import 'package:seek_player/l10n/app_localizations.dart';
import 'package:seek_player/shared/widgets/svg_icon.dart';

/// 播放頁曲名列的愛心按鈕:一鍵把目前曲目加入「我的最愛」,已在裡面則移除。
/// 狀態直接由愛心的空心 / 實心呈現,不另外跳提示。
///
/// 無曲目或「我的最愛」尚未載入時顯示為停用。
class FavoriteToggleButton extends ConsumerWidget {
  const FavoriteToggleButton({super.key, required this.trackId});

  final String? trackId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    final id = trackId;
    // playlistsProvider 在任何清單變動時都會整份重送,這裡只挑出需要的兩個值,
    // 其他清單的變動不會重建按鈕。
    final favoritesId = ref.watch(
      playlistsProvider.select(
        (lists) =>
            lists.valueOrNull?.where((p) => p.isFavorites).firstOrNull?.id,
      ),
    );
    final isFavorite = ref.watch(
      playlistsProvider.select(
        (lists) =>
            id != null &&
            (lists.valueOrNull
                    ?.where((p) => p.isFavorites)
                    .firstOrNull
                    ?.trackIds
                    .contains(id) ??
                false),
      ),
    );

    return IconButton(
      tooltip: isFavorite
          ? l10n.playlist_remove_from_favorites
          : l10n.playlist_add_to_favorites,
      // 已加入時用主題色實心愛心,未加入與旁邊的「更多」同為淡灰。
      color: isFavorite ? scheme.primary : scheme.outline,
      onPressed: id == null || favoritesId == null
          ? null
          : () {
              logAnalyticsAction(
                isFavorite
                    ? PlaylistAction.removeTrack
                    : PlaylistAction.addToPlaylist,
                source: AnalyticsSource.player,
              );
              final repository = ref.read(playlistRepositoryProvider);
              if (isFavorite) {
                repository.removeTrack(favoritesId, id);
              } else {
                repository.addTrack(favoritesId, id);
              }
            },
      icon: SvgIcon(isFavorite ? Assets.icon.heartFilled : Assets.icon.heart),
    );
  }
}
