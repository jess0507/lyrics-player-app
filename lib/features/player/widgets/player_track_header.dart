import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:seek_player/core/analytics/analytics_events.dart';
import 'package:seek_player/core/analytics/analytics_reporter.dart';
import 'package:seek_player/core/audio/audio_player_service.dart';
import 'package:seek_player/features/player/widgets/player_menu_sheet.dart';

/// 封面下方的曲目資訊:靠左的大字曲名(主題色、最多兩行),
/// 下一列左側是偏淡的演出者,右側為「更多」選單按鈕;
/// 沒有演出者時不留空列,按鈕改放在曲名右側。
class PlayerTrackHeader extends ConsumerWidget {
  const PlayerTrackHeader({
    super.key,
    required this.audio,
    required this.enabled,
    required this.displayTitle,
    required this.artist,
    this.trackId,
    this.title,
  });

  final AudioPlayerService audio;
  final bool enabled;

  /// 顯示用的曲名;無曲目時為「未播放」提示。
  final String displayTitle;
  final String artist;

  /// 目前曲目 id 與曲名,傳給「更多」選單;無曲目時為 null。
  final String? trackId;
  final String? title;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final titleText = Text(
      displayTitle,
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      style: theme.textTheme.headlineSmall?.copyWith(
        color: enabled ? scheme.primary : scheme.outline,
        fontWeight: FontWeight.w700,
      ),
    );
    final actions = [
      IconButton(
        tooltip: MaterialLocalizations.of(context).showMenuTooltip,
        color: scheme.outline,
        onPressed: enabled
            ? () {
                logAnalyticsAction(PlayerAction.moreMenuOpen);
                showPlayerMenuSheet(
                  context,
                  ref,
                  audio: audio,
                  trackId: trackId,
                  title: title,
                );
              }
            : null,
        icon: const Icon(Icons.more_vert_rounded),
      ),
    ];
    return Padding(
      // 右側少留 12:IconButton 本身已有 12 的內距,圖示才會對齊 24 的頁緣。
      padding: const EdgeInsets.only(left: 24, right: 12),
      child: artist.isEmpty
          // 沒有演出者:不留空的一列,按鈕直接放在曲名右側。
          ? Row(
              children: [
                Expanded(child: titleText),
                const SizedBox(width: 8),
                ...actions,
              ],
            )
          // 有演出者:曲名獨佔一列,演出者在下一列左側、按鈕在右側。
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: titleText,
                ),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        artist,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodyLarge?.copyWith(
                          color: scheme.outline,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    ...actions,
                  ],
                ),
              ],
            ),
    );
  }
}
