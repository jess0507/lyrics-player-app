import 'package:flutter/material.dart';

/// [LibrarySectionTabs] 最右側的動作按鈕(例如排序):固定在 tag 列的結尾側,
/// 底下鋪頁面底色,tag 太多或螢幕太窄時 tag 會捲到按鈕背後;
/// 起始側以一小段漸層淡出,tag 不會被硬生生切掉。
///
/// 每個區塊都放同一顆按鈕、位置與外觀完全相同,切換區塊時看起來固定不動
/// (不做淡出 / 淡入,否則換頁途中按鈕會閃一下)。
class LibrarySectionTabsTrailing extends StatelessWidget {
  const LibrarySectionTabsTrailing({super.key, required this.child});

  /// 佔用的寬度(漸層 + 按鈕 + 結尾側留白);tag 列據此在結尾側留出捲動空間。
  static const width = _fadeWidth + _buttonWidth + _endInset;

  static const _fadeWidth = 16.0;
  static const _buttonWidth = 48.0;
  static const _endInset = 4.0;

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).scaffoldBackgroundColor;
    return Row(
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
    );
  }
}
