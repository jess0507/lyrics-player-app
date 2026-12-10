import 'package:flutter/material.dart';

/// 對話框按鈕的語氣,決定文字顏色。
enum DialogActionTone {
  /// 一般動作(確認、建立、取消):主題色。
  primary,

  /// 破壞性對話框裡的「取消」:用 `onSurface`,把顏色讓給旁邊的刪除鈕。
  neutral,

  /// 刪除、清空、重設等無法復原的動作:`error` 紅色。
  destructive,
}

/// 對話框底部的文字按鈕,全 app 的 dialog 共用,統一字級、字重與顏色。
/// [onPressed] 為 null 時停用(變灰)。
class DialogActionButton extends StatelessWidget {
  const DialogActionButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.tone = DialogActionTone.primary,
  });

  final String label;
  final VoidCallback? onPressed;
  final DialogActionTone tone;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return TextButton(
      style: TextButton.styleFrom(
        foregroundColor: switch (tone) {
          DialogActionTone.primary => scheme.primary,
          DialogActionTone.neutral => scheme.onSurface,
          DialogActionTone.destructive => scheme.error,
        },
        textStyle: theme.textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.w500,
        ),
      ),
      onPressed: onPressed,
      child: Text(label),
    );
  }
}
