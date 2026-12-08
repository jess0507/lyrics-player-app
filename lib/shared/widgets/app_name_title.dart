import 'package:flutter/material.dart';
import 'package:seek_player/l10n/app_localizations.dart';

/// 分頁根頁頂欄的標題:app 名稱,接在 AppLogoLeading 的圖示後面組成品牌列。
/// 各分頁共用同一個標題,不再各自顯示分頁名稱(底部導覽列已標示所在分頁)。
class AppNameTitle extends StatelessWidget {
  const AppNameTitle({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Text(
      AppLocalizations.of(context)!.app_title,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      // 品牌名稱是頂欄的主標題,用粗體。
      style: theme.textTheme.titleLarge?.copyWith(
        fontWeight: FontWeight.w800,
        color: theme.colorScheme.onSurface,
      ),
    );
  }
}
