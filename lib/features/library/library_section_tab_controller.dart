import 'package:flutter/material.dart';

/// 「媒體庫」區塊切換用的 TabController:切到相鄰區塊播滑動動畫,
/// 跨過中間區塊時直接跳頁。
///
/// 跨頁的滑動動畫中 TabBarView 會暫時調換頁面順序、只滑一頁寬,動畫值卻
/// 走了好幾頁,會讓頂欄與切換列跟著滑走(見 LibrarySwipePin),所以不播。
class LibrarySectionTabController extends TabController {
  LibrarySectionTabController({
    required super.length,
    required super.vsync,
    super.initialIndex,
  });

  /// TabBarView 換頁時讀這個值決定滑動或跳頁:剛完成的切換若跨頁就回傳零。
  @override
  Duration get animationDuration => (index - previousIndex).abs() > 1
      ? Duration.zero
      : super.animationDuration;

  @override
  void animateTo(int value, {Duration? duration, Curve curve = Curves.ease}) {
    super.animateTo(
      value,
      duration: (value - index).abs() > 1 ? Duration.zero : duration,
      curve: curve,
    );
  }
}
