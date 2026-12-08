import 'package:flutter/material.dart';

/// 讓 [child] 在左右滑動切換區塊時留在螢幕原位,不跟著所屬頁面滑走。
///
/// 「媒體庫」的各區塊各自帶 Scaffold(頂欄 + 切換列),整頁放在 TabBarView 裡
/// 滑動;把頂欄與切換列包在這裡,以反向位移抵銷頁面的滑動量,看起來就像
/// 固定不動、只有下方內容在滑。
///
/// 位移量由 TabController 的動畫值換算,只在動畫值與頁面位置一致時成立:
/// 跨過中間區塊的切換須為直接跳頁(見 LibrarySectionTabController),
/// 相鄰區塊才能播滑動動畫。
class LibrarySwipePin extends StatelessWidget {
  const LibrarySwipePin({
    super.key,
    required this.animation,
    required this.index,
    required this.child,
  });

  /// TabController 的 animation:值為目前的頁面位置(可為小數)。
  final Animation<double> animation;

  /// [child] 所屬頁面的索引。
  final int index;

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return AnimatedBuilder(
      animation: animation,
      child: child,
      builder: (context, child) {
        // 頁面相對螢幕位移了 (index - 位置) 個頁寬,反向補回來。
        final dx = (animation.value - index) * width;
        return Transform.translate(
          offset: Offset(rtl ? -dx : dx, 0),
          child: child,
        );
      },
    );
  }
}
