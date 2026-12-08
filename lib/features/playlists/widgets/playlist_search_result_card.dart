import 'package:flutter/material.dart';
import 'package:seek_player/shared/widgets/highlighted_text.dart';

/// 縮圖邊長:搜尋結果的卡片比清單頁的 PlaylistCard 矮。
const _kThumbnailSize = 56.0;

/// 搜尋結果中的播放清單卡片:縮圖、名稱(符合關鍵字的片段標色)、右側項目數。
/// 清單是因為裡面的曲目符合而列出時,名稱下方顯示那首曲名。
class PlaylistSearchResultCard extends StatelessWidget {
  const PlaylistSearchResultCard({
    super.key,
    required this.name,
    required this.count,
    required this.query,
    required this.onTap,
    this.icon,
    this.matchedTitle,
  });

  final String name;

  /// 項目數(曲目或書籤);0 時不顯示。
  final int count;

  /// 搜尋關鍵字,用來標示命中的片段。
  final String query;

  final VoidCallback onTap;

  /// 系統清單的類型圖示;null 用預設的清單圖示。
  final Widget? icon;

  /// 清單內第一首符合關鍵字的曲名;清單內沒有符合的曲目時為 null。
  final String? matchedTitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    // 輔助文字顏色已調淡,字重用 w500 避免看起來單薄。
    final secondary = theme.textTheme.bodySmall?.copyWith(
      color: scheme.outline,
      fontWeight: FontWeight.w500,
    );
    final matchedTitle = this.matchedTitle;
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Row(
            children: [
              // 縮圖:淡灰底的圓角方塊,圓角與卡片(20)扣掉內距後同心。
              Container(
                width: _kThumbnailSize,
                height: _kThumbnailSize,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: scheme.outline.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: IconTheme.merge(
                  // 大面積圖示調淡,不用接近黑的顏色。
                  data: IconThemeData(
                    size: 28,
                    color: scheme.outline.withValues(alpha: 0.6),
                  ),
                  child: icon ?? const Icon(Icons.queue_music_rounded),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    HighlightedText(
                      name,
                      query: query,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    if (matchedTitle != null) ...[
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(
                            Icons.music_note_outlined,
                            size: 16,
                            color: scheme.outline,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: HighlightedText(
                              matchedTitle,
                              query: query,
                              style: secondary,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: Text(count > 0 ? '$count' : '', style: secondary),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
