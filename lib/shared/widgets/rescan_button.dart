import 'package:flutter/material.dart';
import 'package:seek_player/l10n/app_localizations.dart';

/// 空狀態用的「重新掃描」按鈕。清單有內容時改由下拉清單觸發重新掃描,
/// 清單為空沒得拉,才顯示這顆按鈕。
class RescanButton extends StatelessWidget {
  const RescanButton({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return TextButton.icon(
      style: TextButton.styleFrom(
        backgroundColor: scheme.primaryContainer,
        foregroundColor: scheme.onPrimaryContainer,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      onPressed: onPressed,
      icon: const Icon(Icons.refresh_rounded),
      label: Text(AppLocalizations.of(context)!.music_rescan),
    );
  }
}
