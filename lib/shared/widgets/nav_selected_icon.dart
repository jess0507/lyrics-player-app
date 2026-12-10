import 'package:flutter/material.dart';

/// 底部導覽選中項的 icon:實心圖示後方疊一份往右下偏移的主題色,
/// 做出貼紙般的色塊陰影。
///
/// [child] 必須是跟隨 [IconTheme] 的 icon(如 [Icon]):前景沿用導覽列的
/// 大小 / 顏色,陰影則以 IconTheme 把同一個圖形改成主題色。
class NavSelectedIcon extends StatelessWidget {
  const NavSelectedIcon({super.key, required this.child});

  final Widget child;

  /// 主題色陰影相對前景的位移。
  static const _shadowOffset = Offset(3, 3);

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Transform.translate(
          offset: _shadowOffset,
          child: IconTheme.merge(
            // 陰影只是襯托,調得很淡;太深會跟前景的實心圖形糊在一起。
            data: IconThemeData(color: scheme.primary.withValues(alpha: 0.3)),
            child: child,
          ),
        ),
        child,
      ],
    );
  }
}
