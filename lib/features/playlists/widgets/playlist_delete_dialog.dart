import 'package:flutter/material.dart';

import 'package:seek_player/l10n/app_localizations.dart';
import 'package:seek_player/shared/widgets/dialog_action_button.dart';

/// 刪除播放清單前的確認對話框:標題、一句確認敘述與「取消 / 刪除」兩個文字按鈕。
/// 只刪清單本身,不動清單裡的歌曲。按下刪除回 true,其餘(取消、點外面)回 false。
Future<bool> showPlaylistDeleteDialog(BuildContext context) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (context) => const PlaylistDeleteDialog(),
  );
  return confirmed ?? false;
}

class PlaylistDeleteDialog extends StatelessWidget {
  const PlaylistDeleteDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AlertDialog(
      title: Text(l10n.playlist_delete_title),
      content: Text(l10n.playlist_delete_message),
      actions: [
        DialogActionButton(
          label: l10n.common_cancel,
          tone: DialogActionTone.neutral,
          onPressed: () => Navigator.of(context).pop(false),
        ),
        DialogActionButton(
          label: l10n.common_delete,
          tone: DialogActionTone.destructive,
          onPressed: () => Navigator.of(context).pop(true),
        ),
      ],
    );
  }
}
