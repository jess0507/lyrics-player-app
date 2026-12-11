import 'package:flutter/material.dart';

/// 登入頁的按鈕:全寬的圓角矩形(圓角與輸入框一致)。
///
/// 預設為細灰框的外框樣式(登入方式選項);[filled] 為 true 時
/// 改為主題色實心,給表單的主要動作(登入 / 傳送驗證碼)使用。
class SignInButton extends StatelessWidget {
  const SignInButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.filled = false,
    this.selected = false,
  });

  /// 登入頁按鈕與輸入框共用的圓角。
  static const double radius = 12;

  final String label;
  final VoidCallback? onPressed;

  /// 文字左側的圖示(與文字一起置中)。
  final Widget? icon;
  final bool filled;

  /// 外框樣式下標示「目前展開的登入方式」:外框改主題色並帶淡淡的底色。
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final textStyle = theme.textTheme.titleMedium?.copyWith(
      fontWeight: FontWeight.w500,
    );
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(radius),
    );
    final child = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (icon != null) ...[
          SizedBox.square(dimension: 22, child: Center(child: icon)),
          const SizedBox(width: 12),
        ],
        Flexible(
          child: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis),
        ),
      ],
    );

    if (filled) {
      return FilledButton(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          minimumSize: const Size.fromHeight(52),
          shape: shape,
          textStyle: textStyle,
        ),
        child: child,
      );
    }
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        minimumSize: const Size.fromHeight(52),
        shape: shape,
        foregroundColor: scheme.onSurface,
        iconColor: scheme.outline,
        backgroundColor: selected
            ? scheme.primary.withValues(alpha: 0.08)
            : null,
        side: BorderSide(
          color: selected
              ? scheme.primary.withValues(alpha: 0.6)
              : scheme.outlineVariant,
        ),
        textStyle: textStyle,
      ),
      child: child,
    );
  }
}
