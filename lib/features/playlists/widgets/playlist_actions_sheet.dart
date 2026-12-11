import 'package:flutter/material.dart';

import 'package:seek_player/gen/assets.gen.dart';
import 'package:seek_player/l10n/app_localizations.dart';
import 'package:seek_player/shared/widgets/sheet_header.dart';
import 'package:seek_player/shared/widgets/sheet_action_tile.dart';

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
      final scheme = Theme.of(sheetContext).colorScheme;
      return SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SheetHeader(title: name),
            SheetActionTile(
              icon: Icons.edit_rounded,
              label: l10n.playlist_rename,
              onTap: () {
                Navigator.of(sheetContext).pop();
                onRename();
              },
            ),
            SheetActionTile(
              svgIcon: Assets.icon.trash,
              label: l10n.playlist_delete,
              color: scheme.error,
              onTap: () {
                Navigator.of(sheetContext).pop();
                onDelete();
              },
            ),
            // 底部留白比照排序表單。
            const SizedBox(height: 16),
          ],
        ),
      );
    },
  );
}
