import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:seek_player/core/audio/audio_player_service.dart';
import 'package:seek_player/features/music_list/models/track.dart';
import 'package:seek_player/features/player/providers/current_track_id_provider.dart';
import 'package:seek_player/shared/widgets/highlighted_text.dart';
import 'package:seek_player/shared/widgets/track_leading.dart';

/// 每列的最小高度:縮圖上下各留 8,列與列之間的縮圖不會貼在一起。
const double _kMinHeight = TrackLeading.size + 16;

/// 曲目列表項:圓角縮圖(播放中時疊上跳動指示器)+ 標題(播放中改主題色)
/// + 歌手名,trailing、onTap 與 onLongPress 交由呼叫端決定(音樂庫、播放清單
/// 各自有不同動作)。
///
/// 是否為播放中的曲目由每一列自己訂閱 currentTrackIdProvider:換歌時只有
/// 前後兩列重建,不必由清單整份重建再把結果傳進來。
class TrackListTile extends ConsumerWidget {
  const TrackListTile({
    super.key,
    required this.track,
    required this.audio,
    this.highlightCurrent = false,
    this.contentPadding = const EdgeInsets.symmetric(horizontal: 16.0),
    this.highlight,
    this.trailing,
    this.onTap,
    this.onLongPress,
  });

  final Track track;
  final AudioPlayerService audio;

  /// 這首是目前播放的曲目時是否強調顯示(主題色標題 + 播放指示器)。
  final bool highlightCurrent;
  final EdgeInsetsGeometry contentPadding;

  /// 搜尋關鍵字:標題與歌手名中符合的片段標成主題色;null 不標示。
  final String? highlight;
  final Widget? trailing;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isCurrent =
        highlightCurrent &&
        ref.watch(currentTrackIdProvider.select((id) => id == track.trackId));
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final artist = track.artist;
    return InkWell(
      onTap: onTap,
      onLongPress: onLongPress,
      child: Padding(
        padding: contentPadding,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: _kMinHeight),
          child: Row(
            children: [
              TrackLeading(
                trackId: track.trackId,
                isCurrent: isCurrent,
                audio: audio,
                color: scheme.primary,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    HighlightedText(
                      track.title,
                      query: highlight,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: isCurrent ? scheme.primary : null,
                      ),
                    ),
                    if (artist != null) ...[
                      const SizedBox(height: 2),
                      HighlightedText(
                        artist,
                        query: highlight,
                        // 淡色文字字重拉到 w500,避免看起來單薄。
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: scheme.outline,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              if (trailing != null) ...[const SizedBox(width: 8), trailing!],
            ],
          ),
        ),
      ),
    );
  }
}
