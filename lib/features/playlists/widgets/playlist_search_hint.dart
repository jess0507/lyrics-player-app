import 'package:flutter/material.dart';
import 'package:seek_player/gen/assets.gen.dart';
import 'package:seek_player/shared/widgets/svg_icon.dart';

/// 搜尋頁中央的提示:尚未輸入關鍵字,或沒有符合的結果。
class PlaylistSearchHint extends StatelessWidget {
  const PlaylistSearchHint({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // 大面積的放大鏡調得很淡,當背景插圖而不搶訊息的注意力。
            SvgIcon(
              Assets.icon.search,
              size: 96,
              color: scheme.outline.withValues(alpha: 0.25),
            ),
            const SizedBox(height: 24),
            // 輔助訊息用淡灰;顏色已變淡,字重用 w500 避免單薄。
            Text(
              message,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: scheme.outline,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
