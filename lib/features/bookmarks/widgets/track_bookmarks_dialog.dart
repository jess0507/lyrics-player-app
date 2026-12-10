import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:just_audio_background/just_audio_background.dart';
import 'package:seek_player/core/analytics/analytics_events.dart';
import 'package:seek_player/core/analytics/analytics_reporter.dart';
import 'package:seek_player/core/audio/audio_player_service.dart';
import 'package:seek_player/features/bookmarks/models/bookmark_entity.dart';
import 'package:seek_player/features/bookmarks/providers/track_bookmarks_provider.dart';
import 'package:seek_player/features/playlists/models/playlist_entity.dart';
import 'package:seek_player/l10n/app_localizations.dart';
import 'package:seek_player/shared/format.dart';
import 'package:seek_player/shared/widgets/dialog_action_button.dart';

/// 清單最大高度,書籤多時在對話框內捲動。
const _kListMaxHeight = 320.0;

/// 「這首歌的書籤」對話框:依時間點列出 [trackId] 的書籤(有註記時一併顯示),
/// 點選跳到該時間點;下方「更多書籤」關閉播放頁並前往「書籤」播放清單。
Future<void> showTrackBookmarksDialog(
  BuildContext context, {
  required String trackId,
}) => showDialog<void>(
  context: context,
  builder: (_) => _TrackBookmarksDialog(trackId: trackId),
);

class _TrackBookmarksDialog extends ConsumerWidget {
  const _TrackBookmarksDialog({required this.trackId});

  final String trackId;

  /// 跳到書籤時間點並關閉對話框。對話框開著時可能已自動換下一首,
  /// 不是同一首就不 seek。
  void _seekTo(BuildContext context, WidgetRef ref, BookmarkEntity bookmark) {
    logAnalyticsAction(PlayerAction.bookmarkSeek);
    final player = ref.read(audioPlayerServiceProvider).player;
    final tag = player.sequenceState?.currentSource?.tag;
    if (tag is MediaItem && tag.id == trackId) player.seek(bookmark.position);
    Navigator.of(context).pop();
  }

  /// 前往「書籤」播放清單(媒體庫分頁)。對話框與播放頁都是疊在 root navigator 上的 imperative route,
  /// 先全部關掉(退到 go_router 的 page),再切到書籤頁;書籤頁點選書籤時
  /// 才能重新開啟播放頁。
  void _openBookmarksPage(BuildContext context) {
    logAnalyticsAction(PlayerAction.bookmarkMore);
    final router = GoRouter.of(context);
    Navigator.of(
      context,
      rootNavigator: true,
    ).popUntil((route) => route.settings is Page);
    router.go('/library/playlists/${SystemPlaylistIds.bookmarks}');
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final bookmarks = ref.watch(trackBookmarksProvider(trackId));
    return AlertDialog(
      title: Text(l10n.bookmark_track_list),
      contentPadding: const EdgeInsets.only(top: 12),
      content: bookmarks.isEmpty
          ? Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              child: Text(l10n.bookmark_track_empty),
            )
          : ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: _kListMaxHeight),
              child: SizedBox(
                width: double.maxFinite,
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: bookmarks.length,
                  itemBuilder: (context, index) {
                    final bookmark = bookmarks[index];
                    final note = bookmark.note;
                    return ListTile(
                      key: ValueKey(bookmark.id),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 24,
                      ),
                      leading: Icon(
                        Icons.bookmark_outline,
                        color: theme.colorScheme.primary,
                      ),
                      title: Text(
                        formatDuration(bookmark.position),
                        style: const TextStyle(
                          fontFeatures: [FontFeature.tabularFigures()],
                        ),
                      ),
                      subtitle: note == null
                          ? null
                          : Text(
                              note,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                      onTap: () => _seekTo(context, ref, bookmark),
                    );
                  },
                ),
              ),
            ),
      actions: [
        DialogActionButton(
          label: l10n.bookmark_more,
          onPressed: () => _openBookmarksPage(context),
        ),
      ],
    );
  }
}
