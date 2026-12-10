import 'package:flutter/material.dart';

import 'package:seek_player/features/library/models/folder_summary.dart';
import 'package:seek_player/features/playlists/models/track_folder.dart';

/// 「媒體庫 › 資料夾」的單一資料夾卡片:左側資料夾圖示,右側名稱、曲目數與
/// 前幾首曲名預覽。點選進入該資料夾的曲目清單。
class FolderCard extends StatelessWidget {
  const FolderCard({
    super.key,
    required this.folder,
    required this.previewTitles,
    required this.onTap,
  });

  final TrackFolder folder;

  /// 預覽的曲名,最多顯示 [kFolderPreviewCount] 首。
  final List<String> previewTitles;

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final secondary = theme.textTheme.bodySmall?.copyWith(
      color: scheme.outline,
    );

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: InkWell(
        onTap: onTap,
        child: Tooltip(
          message: folder.path,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.folder,
                  size: 56,
                  // 主題色調淡,避免大面積圖示太搶眼。
                  color: scheme.primary.withValues(alpha: 0.6),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        folder.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      for (final title in previewTitles.take(
                        kFolderPreviewCount,
                      ))
                        Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Row(
                            children: [
                              Icon(
                                Icons.music_note_outlined,
                                size: 16,
                                color: scheme.outline,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  title,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: secondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
                // 曲目數獨立一欄靠右上,名稱與曲名預覽都止於它的左側。
                const SizedBox(width: 16),
                Text('${folder.trackCount}', style: secondary),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
