import 'package:flutter/material.dart';

import 'package:seek_player/shared/widgets/track_leading.dart';

/// 播放清單詳細頁曲目清單最後一列的「新增歌曲」:版面對齊曲目列
/// (`TrackListTile`)——同尺寸的圓角方塊放加號,右側為標籤;整列用偏淡的灰,
/// 不搶過上方的曲目。清單為空時也顯示,作為唯一的一列。
class PlaylistAddTracksTile extends StatelessWidget {
  const PlaylistAddTracksTile({
    super.key,
    required this.label,
    required this.onTap,
  });

  final String label;

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    // 加號與標籤用偏淡的灰(outline),不用接近黑的 onSurface 系。
    final color = scheme.outline;

    return InkWell(
      onTap: onTap,
      child: Padding(
        // 與曲目列相同:左右 16、縮圖上下各留 8。
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          children: [
            Container(
              width: TrackLeading.size,
              height: TrackLeading.size,
              decoration: BoxDecoration(
                color: scheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(Icons.add_rounded, size: 26, color: color),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                // 字級 / 字重與曲目列的標題一致,只有顏色調淡。
                style: theme.textTheme.titleMedium?.copyWith(
                  color: color,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
