import 'package:flutter/material.dart';
import 'package:seek_player/l10n/app_localizations.dart';

/// 「媒體庫」各區塊的排序按鈕:放在區塊切換列(tag 列)最右側,
/// 沒有切換列的頁面(單一資料夾)則放頂欄。
class LibrarySortButton extends StatelessWidget {
  const LibrarySortButton({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: AppLocalizations.of(context)!.tools_sort_by,
      icon: const Icon(Icons.sort_rounded),
      onPressed: onPressed,
    );
  }
}
