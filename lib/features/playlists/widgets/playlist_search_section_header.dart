import 'package:flutter/material.dart';

/// 搜尋結果各區塊(播放清單 / 歌曲)的標題列;[onPlayAll] 不為 null 時
/// 標題旁多一顆「全部播放」膠囊按鈕。
class PlaylistSearchSectionHeader extends StatelessWidget {
  const PlaylistSearchSectionHeader({
    super.key,
    required this.title,
    this.playAllLabel,
    this.onPlayAll,
  });

  final String title;
  final String? playAllLabel;
  final VoidCallback? onPlayAll;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 6),
      child: Row(
        children: [
          Text(
            title,
            style: theme.textTheme.titleMedium?.copyWith(
              color: scheme.outline,
              fontWeight: FontWeight.w600,
            ),
          ),
          if (onPlayAll != null) ...[
            const SizedBox(width: 12),
            Material(
              color: scheme.surfaceContainerHighest,
              shape: const StadiumBorder(),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: onPlayAll,
                child: Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(8, 4, 12, 4),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.play_arrow_rounded,
                        size: 20,
                        color: scheme.primary,
                      ),
                      const SizedBox(width: 2),
                      Text(
                        playAllLabel ?? '',
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: scheme.primary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
