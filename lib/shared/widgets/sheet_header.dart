import 'package:flutter/material.dart';

/// 操作底部表單最上方的標題列:[leading](封面等,可省略)+ 項目名稱,
/// 下方接一條分隔線。播放清單、曲目等長按表單共用,排版才會一致。
class SheetHeader extends StatelessWidget {
  const SheetHeader({super.key, required this.title, this.leading});

  final String title;

  /// 名稱左側的 widget;需要與名稱的間距時由它自己帶(沒有內容時才不會留白)。
  final Widget? leading;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
          child: Row(
            children: [
              ?leading,
              Expanded(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
        const Divider(height: 1),
      ],
    );
  }
}
