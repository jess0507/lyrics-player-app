import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:seek_player/core/analytics/analytics_events.dart';
import 'package:seek_player/core/analytics/analytics_reporter.dart';
import 'package:seek_player/features/music_list/models/track.dart';
import 'package:seek_player/features/playlists/services/playlist_repository.dart';
import 'package:seek_player/l10n/app_localizations.dart';
import 'package:seek_player/shared/widgets/track_leading.dart';

/// 「新增歌曲」頁曲目清單上方的「全選」列:左側圓形勾選鈕(全部已加入時
/// 為實心)+ 主題色標籤,對象為目前篩選 / 搜尋出的 [tracks]。
/// 全部已加入時點選改為取消全選(移除這些曲目),否則加入尚未加入者。
class PlaylistSelectAllTile extends ConsumerWidget {
  const PlaylistSelectAllTile({
    super.key,
    required this.playlistId,
    required this.tracks,
    required this.addedIds,
    required this.analyticsSource,
  });

  final int playlistId;
  final List<Track> tracks;
  final Set<String> addedIds;
  final AnalyticsSource analyticsSource;

  void _toggle(WidgetRef ref, bool allAdded) {
    final repo = ref.read(playlistRepositoryProvider);
    logAnalyticsAction(
      allAdded
          ? PlaylistAction.deselectAllTracks
          : PlaylistAction.selectAllTracks,
      source: analyticsSource,
    );
    if (allAdded) {
      repo.removeTracks(playlistId, {for (final t in tracks) t.trackId});
    } else {
      repo.addTracks(playlistId, [
        for (final t in tracks)
          if (!addedIds.contains(t.trackId)) t.trackId,
      ]);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final allAdded =
        tracks.isNotEmpty && tracks.every((t) => addedIds.contains(t.trackId));
    return Semantics(
      checked: allAdded,
      child: InkWell(
        onTap: tracks.isEmpty ? null : () => _toggle(ref, allAdded),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Row(
            children: [
              // 勾選鈕置中於曲目縮圖那一欄,標籤與下方曲目標題對齊。
              SizedBox(
                width: TrackLeading.size,
                child: Icon(
                  allAdded
                      ? Icons.radio_button_checked_rounded
                      : Icons.radio_button_unchecked_rounded,
                  size: 28,
                  // 未全選時用偏淡的灰,全選後才上主題色。
                  color: allAdded ? scheme.primary : scheme.outlineVariant,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  l10n.playlist_select_all,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  // 字級 / 字重與曲目列的標題一致,顏色用主題色。
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: scheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
