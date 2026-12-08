import 'package:flutter/material.dart';
import 'package:seek_player/shared/theme/app_theme.dart';

/// [LibrarySectionTabs] 的單一 tag:未選中時也有自己的膠囊底色,
/// 讓每個 tag 都看得出是可點的分頁。
///
/// 選中的底色由 TabBar 的 indicator 畫在 tag 底下;這裡的底色半透明,
/// 疊在 indicator 上會把主題色洗淡,所以依滑動進度淡出:
/// indicator 滑到這個 tag 時完全透明,離開一格以上才恢復。
class LibrarySectionTabPill extends StatelessWidget {
  const LibrarySectionTabPill({
    super.key,
    required this.animation,
    required this.index,
    required this.label,
  });

  /// TabController 的滑動進度(值為目前所在的 tab index,可為小數)。
  final Animation<double> animation;
  final int index;
  final String label;

  @override
  Widget build(BuildContext context) {
    final color = AppTheme.cardColor(Theme.of(context).colorScheme);
    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        final distance = (animation.value - index).abs().clamp(0.0, 1.0);
        return DecoratedBox(
          decoration: ShapeDecoration(
            color: color.withValues(alpha: color.a * distance),
            shape: const StadiumBorder(),
          ),
          child: child,
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Center(widthFactor: 1, child: Text(label)),
      ),
    );
  }
}
