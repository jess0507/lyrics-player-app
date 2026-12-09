import 'package:flutter/material.dart';

/// [LibrarySectionTabs] 最右側的動作按鈕(例如排序):固定在 tag 列的結尾側,
/// 底下鋪頁面底色,tag 太多或螢幕太窄時 tag 會捲到按鈕背後;
/// 起始側以一小段漸層淡出,tag 不會被硬生生切掉。
///
/// 按鈕只屬於 [index] 這個區塊:左右滑動切換區塊時依滑動進度淡出 / 淡入,
/// 不會在換頁結束的瞬間才突然出現或消失。
class LibrarySectionTabsTrailing extends StatelessWidget {
  const LibrarySectionTabsTrailing({
    super.key,
    required this.animation,
    required this.index,
    required this.child,
  });

  /// 佔用的寬度(漸層 + 按鈕 + 結尾側留白);tag 列據此在結尾側留出捲動空間。
  static const width = _fadeWidth + _buttonWidth + _endInset;

  static const _fadeWidth = 16.0;
  static const _buttonWidth = 48.0;
  static const _endInset = 4.0;

  /// TabController 的滑動進度(值為目前所在的 tab index,可為小數)。
  final Animation<double> animation;

  /// 按鈕所屬區塊的索引。
  final int index;

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).scaffoldBackgroundColor;
    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        final distance = (animation.value - index).abs().clamp(0.0, 1.0);
        return IgnorePointer(
          ignoring: distance > 0.5,
          child: Opacity(opacity: 1 - distance, child: child),
        );
      },
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: _fadeWidth,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: AlignmentDirectional.centerStart,
                  end: AlignmentDirectional.centerEnd,
                  colors: [color.withValues(alpha: 0), color],
                ),
              ),
            ),
          ),
          ColoredBox(
            color: color,
            child: Padding(
              padding: const EdgeInsetsDirectional.only(end: _endInset),
              child: SizedBox(
                width: _buttonWidth,
                child: Center(child: child),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
