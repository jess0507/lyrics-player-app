import 'package:flutter/material.dart';
import 'package:seek_player/features/playlists/providers/playlist_preview_provider.dart';
import 'package:seek_player/l10n/app_localizations.dart';

/// 縮圖邊長。
const _kThumbnailSize = 88.0;

/// 「媒體庫 › 播放清單」的單一清單卡片:左側圓角縮圖,右側名稱、
/// 前幾首曲名預覽,右上角是項目數。點選進入該清單。
class PlaylistCard extends StatelessWidget {
  const PlaylistCard({
    super.key,
    required this.name,
    required this.count,
    required this.previewTitles,
    required this.onTap,
    this.icon,
    this.emptyLabel,
    this.onLongPress,
    this.onRename,
    this.onDelete,
  });

  final String name;

  /// 項目數(曲目或書籤);0 時不顯示。
  final int count;

  /// 預覽的曲名,最多顯示 [kPlaylistPreviewTitleCount] 首。
  final List<String> previewTitles;

  final VoidCallback onTap;

  /// 長按卡片;使用者清單用來開操作表單,系統清單為 null。
  final VoidCallback? onLongPress;

  /// 縮圖裡的圖示,系統清單用來標示類型;使用者清單為 null(縮圖留空)。
  final Widget? icon;

  /// 沒有任何項目時,取代曲名預覽的說明文字。
  final String? emptyLabel;

  /// 重新命名 / 刪除;兩者皆為 null(系統清單)時不顯示選單。
  final VoidCallback? onRename;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context)!;
    // 輔助文字顏色已調淡,字重用 w500 避免看起來單薄。
    final secondary = theme.textTheme.bodySmall?.copyWith(
      color: scheme.outline,
      fontWeight: FontWeight.w500,
    );
    final hasMenu = onRename != null || onDelete != null;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: InkWell(
        onTap: onTap,
        onLongPress: onLongPress,
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 縮圖:淡灰底的圓角方塊,圓角與卡片(20)扣掉內距後同心。
              // 系統清單在裡面放類型圖示;使用者清單留空。
              Container(
                width: _kThumbnailSize,
                height: _kThumbnailSize,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: scheme.outline.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: icon == null
                    ? null
                    : IconTheme.merge(
                        // 大面積圖示調淡,不用接近黑的顏色。
                        data: IconThemeData(
                          size: 40,
                          color: scheme.outline.withValues(alpha: 0.6),
                        ),
                        child: icon!,
                      ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 2),
                      if (previewTitles.isEmpty && emptyLabel != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Text(
                            emptyLabel!,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: secondary,
                          ),
                        ),
                      for (final title in previewTitles.take(
                        kPlaylistPreviewTitleCount,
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
              ),
              // 項目數靠右上;使用者清單的選單放在它下方,不佔名稱那一行的寬度。
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 10, right: 8),
                    child: Text(count > 0 ? '$count' : '', style: secondary),
                  ),
                  if (hasMenu)
                    PopupMenuButton<VoidCallback>(
                      icon: Icon(
                        Icons.more_vert_rounded,
                        size: 20,
                        color: scheme.outline,
                      ),
                      onSelected: (action) => action(),
                      itemBuilder: (context) => [
                        if (onRename != null)
                          PopupMenuItem(
                            value: onRename,
                            child: Text(l10n.playlist_rename),
                          ),
                        if (onDelete != null)
                          PopupMenuItem(
                            value: onDelete,
                            child: Text(l10n.playlist_delete),
                          ),
                      ],
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
