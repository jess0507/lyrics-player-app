import 'package:flutter/material.dart';

import 'package:seek_player/shared/theme/app_theme.dart';

/// 「更多」頁的圓角卡片群組:把多個 tile 包在同一張大圓角卡片裡,
/// tile 之間不畫分隔線,靠列高留白區隔。所有區塊共用,讓各列外觀一致。
class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Material(
        color: AppTheme.cardColor(Theme.of(context).colorScheme),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        clipBehavior: Clip.antiAlias,
        child: Column(children: children),
      ),
    );
  }
}
