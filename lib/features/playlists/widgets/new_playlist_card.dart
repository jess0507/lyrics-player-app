import 'package:flutter/material.dart';

/// 播放清單列表最上方的「新增播放清單」卡片:置中的加號與標籤,
/// 點選後建立新清單。
class NewPlaylistCard extends StatelessWidget {
  const NewPlaylistCard({super.key, required this.label, required this.onTap});

  final String label;

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // 加號與標籤用偏淡的灰(outline),不用接近黑的 onSurface 系,
    // 讓整張卡片看起來柔和、不搶過下方的清單。
    final color = theme.colorScheme.outline;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.add_rounded, size: 32, color: color),
              const SizedBox(height: 8),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: color,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
