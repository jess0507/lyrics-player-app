import 'package:flutter/material.dart';

/// 「更多」頁的圓角卡片群組:把多個 tile 包在同一張大圓角卡片裡,
/// tile 之間不畫分隔線,靠列高留白區隔。所有區塊共用,讓各列外觀一致。
class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key, required this.children});

  final List<Widget> children;

  /// 頁面底色:比卡片低一階,讓卡片浮在上面
  /// (淺色為淺灰底、深色為近黑底)。
  static Color pageColor(ColorScheme scheme) =>
      scheme.brightness == Brightness.light
      ? scheme.surfaceContainer
      : scheme.surfaceContainerLowest;

  /// 卡片底色:淺色為近白、深色為深灰。
  static Color cardColor(ColorScheme scheme) =>
      scheme.brightness == Brightness.light
      ? scheme.surfaceContainerLowest
      : scheme.surfaceContainer;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Material(
        color: cardColor(Theme.of(context).colorScheme),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        clipBehavior: Clip.antiAlias,
        child: Column(children: children),
      ),
    );
  }
}
