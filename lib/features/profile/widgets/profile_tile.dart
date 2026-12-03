import 'package:flutter/material.dart';

/// 「更多」頁卡片內的一列:左側 icon、標題,右側可選的目前值與箭頭。
class ProfileTile extends StatelessWidget {
  const ProfileTile({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
    this.value,
    this.showChevron = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  /// 顯示在右側的目前值(例如版本號、登入狀態);null 則不顯示。
  final String? value;

  /// 點擊會導頁的列才顯示右側箭頭。
  final bool showChevron;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.colorScheme.onSurfaceVariant;
    final value = this.value;

    return InkWell(
      onTap: onTap,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 64),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 16, 8),
          child: Row(
            children: [
              Icon(icon, size: 24, color: muted),
              const SizedBox(width: 20),
              Expanded(
                child: Text(
                  label,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleMedium,
                ),
              ),
              if (value != null) ...[
                const SizedBox(width: 12),
                // 值過長(例如 email)時截斷,不擠壓標題。
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 140),
                  child: Text(
                    value,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodyMedium?.copyWith(color: muted),
                  ),
                ),
              ],
              if (showChevron)
                Icon(Icons.chevron_right, size: 20, color: muted)
              else
                const SizedBox(width: 8),
            ],
          ),
        ),
      ),
    );
  }
}
