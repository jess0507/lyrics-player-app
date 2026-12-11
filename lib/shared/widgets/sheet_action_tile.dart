import 'package:flutter/material.dart';

import 'package:seek_player/gen/assets.gen.dart';
import 'package:seek_player/shared/widgets/svg_icon.dart';

/// 底部表單的一列:圖示 + 文字(可帶副標與列尾 widget)。字級、字重、間距與
/// 圓角比照排序表單的選項列(`TrackSortOptionTile`),全 app 的底部表單共用,
/// 看起來才是同一套。
///
/// 預設用偏淡的灰;[color] 用來標示狀態(已選用主題色、破壞性操作用 error)。
/// [onTap] 為 null 時視為停用,整列調淡且不可點。
class SheetActionTile extends StatelessWidget {
  /// 列內文字以外固定佔掉的寬度:表單留白 12×2 + 列內留白 12×2 + 圖示 24
  /// + 圖示與文字間距 16。供呼叫端估算文字可用寬度。
  static const double kLabelInset = 88;

  /// 文字與列尾 widget 的間距。
  static const double kTrailingGap = 12;

  const SheetActionTile({
    super.key,
    this.icon,
    this.svgIcon,
    required this.label,
    required this.onTap,
    this.subtitle,
    this.color,
    this.iconColor,
    this.iconSize,
    this.labelFontSize,
    this.trailing,
  }) : assert(
         icon != null || svgIcon != null,
         'SheetActionTile 需要 icon 或 svgIcon 其中之一',
       );

  /// Material 圖示;有給 [svgIcon] 時不使用。
  final IconData? icon;

  /// SVG 資源圖示(例如垃圾桶);有給時優先於 [icon]。
  final SvgGenImage? svgIcon;
  final String label;
  final VoidCallback? onTap;

  /// 文字下方的說明(日期、演出者等);null 時為單行列。
  final String? subtitle;

  /// 圖示與文字的顏色;null 時用 `scheme.outline`。
  final Color? color;

  /// 只覆寫圖示的顏色(例如資料夾圖示);null 時跟著 [color]。
  final Color? iconColor;
  final double? iconSize;

  /// 覆寫文字字級;null 時用 `bodyLarge` 的字級。給項目名稱偏長的表單整份
  /// 一起縮小用(同一份表單各列應給同一個值,字級才會一致)。
  final double? labelFontSize;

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
    final resolvedIconColor = enabled
        ? iconColor
        : iconColor.withValues(alpha: 0.38);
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
              if (svgIcon case final svgIcon?)
                SvgIcon(svgIcon, size: iconSize, color: resolvedIconColor)
              else
                Icon(icon, size: iconSize, color: resolvedIconColor),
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
                        fontSize: labelFontSize,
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
                const SizedBox(width: kTrailingGap),
                trailing,
              ],
            ],
          ),
        ),
      ),
    );
  }
}
