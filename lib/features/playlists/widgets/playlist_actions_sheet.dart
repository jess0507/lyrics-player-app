import 'package:flutter/material.dart';

import 'package:seek_player/l10n/app_localizations.dart';

/// 長按播放清單卡片的操作底部表單:標題為清單名稱,下方是重新命名 / 刪除。
/// 點選後先收起表單,再呼叫對應的 callback(由呼叫端開對話框)。
Future<void> showPlaylistActionsSheet(
  BuildContext context, {
  required String name,
  required VoidCallback onRename,
  required VoidCallback onDelete,
}) {
  final l10n = AppLocalizations.of(context)!;
  return showModalBottomSheet<void>(
    context: context,
    // 開在 root navigator:從螢幕最下面升起,蓋住底部導覽列與 mini player。
    useRootNavigator: true,
    showDragHandle: true,
    builder: (sheetContext) {
      final theme = Theme.of(sheetContext);
      final scheme = theme.colorScheme;
      return SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const Divider(height: 1),
            ListTile(
              leading: const Icon(Icons.edit_rounded),
              title: Text(l10n.playlist_rename),
              onTap: () {
                Navigator.of(sheetContext).pop();
                onRename();
              },
            ),
            ListTile(
              leading: Icon(Icons.delete_outline_rounded, color: scheme.error),
              title: Text(
                l10n.playlist_delete,
                style: TextStyle(color: scheme.error),
              ),
              onTap: () {
                Navigator.of(sheetContext).pop();
                onDelete();
              },
            ),
          ],
        ),
      );
    },
  );
}
