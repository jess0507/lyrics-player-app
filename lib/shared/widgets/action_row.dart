import 'package:flutter/material.dart';

/// 列表用的動作列:左側圓角底框裡的 icon,中間名稱與說明,右側箭頭。
/// 放在 [ActionRowGroup] 裡,多列共用一張卡片。工具頁的工具與「任務」共用。
class ActionRow extends StatelessWidget {
  const ActionRow({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
    this.description,
  });

  final Widget icon;
  final String label;
  final VoidCallback onTap;

  /// 名稱下方的說明(工具用途、曲數 …);null 時只顯示名稱。
  final String? description;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            _IconTile(icon: icon),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (description case final description?) ...[
                    const SizedBox(height: 4),
                    Text(
                      description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      // 淡色文字用 w500,避免看起來單薄。
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: scheme.outline,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(width: 8),
            Icon(Icons.chevron_right_rounded, color: scheme.outline),
          ],
        ),
      ),
    );
  }
}

/// icon 的圓角底框:淡淡的中性底色襯出 icon,所有列同一個主題色,
/// 不各自上色。
class _IconTile extends StatelessWidget {
  const _IconTile({required this.icon});

  final Widget icon;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      width: 48,
      height: 48,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        // 半透明的 onSurface:淺色主題是淡灰、深色主題是淡白,都比卡片底略深一階。
        color: scheme.onSurface.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(14),
      ),
      child: IconTheme.merge(
        data: IconThemeData(size: 26, color: scheme.primary),
        child: icon,
      ),
    );
  }
}
