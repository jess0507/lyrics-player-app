import 'package:flutter/material.dart';

/// 可隨清單捲動收起的頂欄:[visibility] 為 1 時完整顯示,降到 0 時工具列
/// 往上滑出畫面,只留下狀態列高度,下方內容跟著往上補位。
///
/// Scaffold 的 appBar 欄位允許實際高度小於 preferredSize,body 會貼著
/// 實際高度排,所以直接縮高度即可,不必改成 sliver。
class LibraryCollapsingAppBar extends StatelessWidget {
  const LibraryCollapsingAppBar({
    super.key,
    required this.visibility,
    required this.child,
  });

  /// 頂欄的顯示程度:1 完整顯示、0 完全收起。
  final Animation<double> visibility;

  final PreferredSizeWidget child;

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.paddingOf(context).top;
    final toolbar = child.preferredSize.height;
    final color = Theme.of(context).scaffoldBackgroundColor;
    return AnimatedBuilder(
      animation: visibility,
      child: child,
      builder: (context, child) => Stack(
        children: [
          ClipRect(
            child: Align(
              alignment: Alignment.bottomCenter,
              heightFactor:
                  (top + toolbar * visibility.value) / (top + toolbar),
              child: child,
            ),
          ),
          // 工具列往上滑時會經過狀態列的位置,以頁面底色蓋住(同時擋掉點擊),
          // 才不會和狀態列的圖示疊在一起。
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: top,
            child: ColoredBox(color: color),
          ),
        ],
      ),
    );
  }
}
