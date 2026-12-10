import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:seek_player/core/analytics/analytics_events.dart';
import 'package:seek_player/core/analytics/analytics_reporter.dart';
import 'package:seek_player/features/bookmarks/models/bookmark_item.dart';
import 'package:seek_player/features/bookmarks/services/bookmark_repository.dart';
import 'package:seek_player/l10n/app_localizations.dart';
import 'package:seek_player/shared/format.dart';
import 'package:seek_player/shared/widgets/sheet_action_tile.dart';
import 'package:seek_player/shared/widgets/sheet_header.dart';

/// 書籤長按的操作表單:標題為曲名與書籤時間點(有註記時一併顯示),目前只有「刪除書籤」。
void showBookmarkActionsSheet(
  BuildContext context,
  WidgetRef ref,
  BookmarkItem item,
) {
  final l10n = AppLocalizations.of(context)!;
  showModalBottomSheet<void>(
    context: context,
    // 開在 root navigator:從螢幕最下面升起,蓋住底部導覽列與 mini player。
    useRootNavigator: true,
    showDragHandle: true,
    builder: (sheetContext) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SheetHeader(
            title: item.track.title,
            subtitle: [
              formatDuration(item.bookmark.position),
              ?item.bookmark.note,
            ].join(' · '),
          ),
          SheetActionTile(
            icon: Icons.bookmark_remove_outlined,
            label: l10n.bookmark_delete,
            onTap: () {
              logAnalyticsAction(
                PlaylistAction.removeTrack,
                source: AnalyticsSource.outputBookmarks,
              );
              Navigator.of(sheetContext).pop();
              ref.read(bookmarkRepositoryProvider).delete(item.bookmark.id);
            },
          ),
          // 底部留白比照排序表單。
          const SizedBox(height: 16),
        ],
      ),
    ),
  );
}
