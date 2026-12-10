import 'package:flutter/material.dart';

/// 操作底部表單最上方的標題列:[leading](封面等,可省略)+ 項目名稱
/// (可帶副標),下方接一條分隔線。播放清單、曲目、書籤等長按表單共用,
/// 排版才會一致。
class SheetHeader extends StatelessWidget {
  const SheetHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.leading,
  });

  final String title;

  /// 名稱下方的說明(例如書籤的時間點);null 時不顯示。
  final String? subtitle;

  /// 名稱左側的 widget;需要與名稱的間距時由它自己帶(沒有內容時才不會留白)。
  final Widget? leading;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final subtitle = this.subtitle;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          // 左右 24 = 表單留白 12 + 列內留白 12,與下方各列的圖示對齊(比照排序表單)。
          padding: const EdgeInsets.fromLTRB(24, 4, 24, 12),
          child: Row(
            children: [
              ?leading,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    if (subtitle != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: Text(
                          subtitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w500,
                            color: theme.colorScheme.outline,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SheetDivider(),
        const SizedBox(height: 4),
      ],
    );
  }
}

/// 底部表單內的分隔線:左右內縮、顏色調淡,比照排序表單。
class SheetDivider extends StatelessWidget {
  const SheetDivider({super.key, this.height = 1});

  final double height;

  @override
  Widget build(BuildContext context) {
    return Divider(
      height: height,
      indent: 24,
      endIndent: 24,
      color: Theme.of(
        context,
      ).colorScheme.outlineVariant.withValues(alpha: 0.5),
    );
  }
}
