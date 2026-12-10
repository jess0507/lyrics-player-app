import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:just_audio/just_audio.dart';
import 'package:just_audio_background/just_audio_background.dart';
import 'package:seek_player/core/analytics/analytics_events.dart';
import 'package:seek_player/core/analytics/analytics_reporter.dart';
import 'package:seek_player/core/audio/audio_player_service.dart';
import 'package:seek_player/features/bookmarks/providers/output_bookmark_items_provider.dart';
import 'package:seek_player/features/bookmarks/services/open_bookmark.dart';
import 'package:seek_player/features/bookmarks/widgets/bookmark_actions_sheet.dart';
import 'package:seek_player/features/playlists/models/playlist_entity.dart';
import 'package:seek_player/features/playlists/services/playlist_repository.dart';
import 'package:seek_player/l10n/app_localizations.dart';
import 'package:seek_player/shared/format.dart';
import 'package:seek_player/shared/widgets/track_list_tile.dart';

/// 列表右側註記的最大寬度,過長以省略號截斷,不擠壓曲名。
const _kNoteMaxWidth = 120.0;

/// 「書籤」播放清單的內容:列出書籤(新到舊),右側為書籤時間點,有註記時顯示在時間下方。
/// 點選從書籤位置播放並開播放頁;長按開操作表單(刪除)。
class OutputBookmarksPage extends ConsumerWidget {
  const OutputBookmarksPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final items = ref.watch(outputBookmarkItemsProvider);
    final audio = ref.watch(audioPlayerServiceProvider);
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.output_bookmarks)),
      body: items.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Text(
                  l10n.output_bookmarks_empty,
                  textAlign: TextAlign.center,
                ),
              ),
            )
          : StreamBuilder<SequenceState?>(
              stream: audio.player.sequenceStateStream,
              builder: (context, snapshot) {
                final tag = snapshot.data?.currentSource?.tag;
                final currentId = tag is MediaItem ? tag.id : null;
                return ListView.builder(
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    final item = items[index];
                    final note = item.bookmark.note;
                    return TrackListTile(
                      key: ValueKey(item.bookmark.id),
                      track: item.track,
                      audio: audio,
                      isCurrent: item.track.trackId == currentId,
                      trailing: Padding(
                        padding: const EdgeInsetsDirectional.only(end: 8),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              formatDuration(item.bookmark.position),
                              style: theme.textTheme.labelMedium?.copyWith(
                                color: theme.colorScheme.primary,
                                fontFeatures: const [
                                  FontFeature.tabularFigures(),
                                ],
                              ),
                            ),
                            if (note != null)
                              ConstrainedBox(
                                constraints: const BoxConstraints(
                                  maxWidth: _kNoteMaxWidth,
                                ),
                                child: Text(
                                  note,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: theme.colorScheme.onSurfaceVariant,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                      onTap: () {
                        logAnalyticsAction(
                          PlaylistAction.playTrack,
                          source: AnalyticsSource.outputBookmarks,
                        );
                        // 本頁即「書籤」清單的詳細頁。
                        ref
                            .read(playlistRepositoryProvider)
                            .markPlayed(SystemPlaylistIds.bookmarks);
                        openBookmark(context, ref, items, item);
                      },
                      onLongPress: () =>
                          showBookmarkActionsSheet(context, ref, item),
                    );
                  },
                );
              },
            ),
    );
  }
}
