import 'package:flutter/material.dart';

/// 底部表單的一列:圖示 + 文字(可帶副標與列尾 widget)。字級、字重、間距與
/// 圓角比照排序表單的選項列(`TrackSortOptionTile`),全 app 的底部表單共用,
/// 看起來才是同一套。
///
/// 預設用偏淡的灰;[color] 用來標示狀態(已選用主題色、破壞性操作用 error)。
/// [onTap] 為 null 時視為停用,整列調淡且不可點。
class SheetActionTile extends StatelessWidget {
  const SheetActionTile({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
    this.subtitle,
    this.color,
    this.iconColor,
    this.iconSize,
    this.trailing,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onTap;

  /// 文字下方的說明(日期、演出者等);null 時為單行列。
  final String? subtitle;

  /// 圖示與文字的顏色;null 時用 `scheme.outline`。
  final Color? color;

  /// 只覆寫圖示的顏色(例如資料夾圖示);null 時跟著 [color]。
  final Color? iconColor;
  final double? iconSize;

  /// 列尾的 widget(例如已加入的打勾、目前的設定值)。
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final subtitle = this.subtitle;
    final enabled = onTap != null;
    final base = this.color ?? theme.colorScheme.outline;
    final color = enabled ? base : base.withValues(alpha: 0.38);
    final iconColor = this.iconColor ?? color;
    return Padding(
      // 與排序表單相同:表單左右留 12,列內再留 12。
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          // 有副標的列本身較高,上下留白收一點。
          padding: EdgeInsets.symmetric(
            horizontal: 12,
            vertical: subtitle == null ? 16 : 12,
          ),
          child: Row(
            children: [
              Icon(
                icon,
                size: iconSize,
                color: enabled ? iconColor : iconColor.withValues(alpha: 0.38),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w500,
                        color: color,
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
                            color: color.withValues(alpha: color.a * 0.7),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              if (trailing case final trailing?) ...[
                const SizedBox(width: 12),
                trailing,
              ],
            ],
          ),
        ),
      ),
    );
  }
}
