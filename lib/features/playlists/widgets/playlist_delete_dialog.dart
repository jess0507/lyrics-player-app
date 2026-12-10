import 'package:flutter/material.dart';

import 'package:seek_player/l10n/app_localizations.dart';

/// 刪除播放清單前的確認對話框:只有標題與「取消 / 刪除」兩個文字按鈕。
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
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final actionStyle = theme.textTheme.titleMedium?.copyWith(
      fontWeight: FontWeight.w500,
    );

    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      titlePadding: const EdgeInsets.fromLTRB(28, 28, 28, 0),
      // 沒有內文:標題下方直接留白接按鈕列。
      contentPadding: const EdgeInsets.only(top: 20),
      actionsPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      title: Text(
        l10n.playlist_delete_title,
        style: theme.textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.w700,
        ),
      ),
      actions: [
        TextButton(
          style: TextButton.styleFrom(
            foregroundColor: scheme.onSurface,
            textStyle: actionStyle,
          ),
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(l10n.common_cancel),
        ),
        TextButton(
          style: TextButton.styleFrom(
            foregroundColor: scheme.error,
            textStyle: actionStyle,
          ),
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(l10n.common_delete),
        ),
      ],
    );
  }
}
