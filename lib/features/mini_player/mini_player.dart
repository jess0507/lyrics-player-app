import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:just_audio/just_audio.dart';
import 'package:just_audio_background/just_audio_background.dart';
import 'package:seek_player/core/analytics/analytics_events.dart';
import 'package:seek_player/core/analytics/analytics_reporter.dart';
import 'package:seek_player/shared/widgets/marquee_text.dart';

import 'package:seek_player/core/audio/audio_player_service.dart';
import 'package:seek_player/features/cover/providers/track_artwork_provider.dart';
import 'package:seek_player/gen/assets.gen.dart';
import 'package:seek_player/shared/theme/app_theme.dart';
import 'package:seek_player/shared/widgets/cover_image.dart';
import 'package:seek_player/features/player/providers/playback_controller.dart';
import 'package:seek_player/features/player/providers/player_page_controller.dart';
import 'package:seek_player/features/mini_player/widgets/mini_play_pause_button.dart';
import 'package:seek_player/features/mini_player/widgets/mini_position_text.dart';
import 'package:seek_player/features/mini_player/widgets/swipe_track_area.dart';

/// 顯示於底部導覽列上方的迷你播放器。
///
/// 有正在播放的曲目時才顯示，呈現曲名與上一首 / 播放暫停 / 下一首按鈕；
/// 點擊本體（按鈕以外區域）會以 modal sheet 往上展開全螢幕播放器。
class MiniPlayer extends ConsumerWidget {
  const MiniPlayer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 確保背景統計 / 監聽器已啟動（與全螢幕播放器共用同一個 controller）。
    ref.watch(playbackControllerProvider);
    final audio = ref.watch(audioPlayerServiceProvider);
    final scheme = Theme.of(context).colorScheme;

    return StreamBuilder<SequenceState?>(
      stream: audio.player.sequenceStateStream,
      builder: (context, snapshot) {
        final currentItem = snapshot.data?.currentSource?.tag;
        if (currentItem is! MediaItem) return const SizedBox.shrink();

        final title = currentItem.title;
        final artist = currentItem.artist ?? '';
        final cover = ref
            .watch(trackArtworkProvider(currentItem.id))
            .valueOrNull;

        // 佔位圖底色:主題色淡淡疊在 mini player 底色上,與之略有區隔。
        final placeholder = ColoredBox(
          color: scheme.primary.withValues(alpha: 0.12),
          child: Center(
            child: Assets.icon.music.svg(
              width: 24,
              height: 24,
              colorFilter: ColorFilter.mode(scheme.outline, BlendMode.srcIn),
            ),
          ),
        );

        return Padding(
          // 與左右兩側、下方導覽列保持距離,呈現圓潤的漂浮卡片效果。
          padding: const EdgeInsets.fromLTRB(8, 0, 8, 6),
          child: Material(
            // 帶主題色調的底色,與頁面底色 / 卡片拉開對比。
            color: AppTheme.tintedSurface(scheme),
            borderRadius: BorderRadius.circular(20),
            clipBehavior: Clip.antiAlias,
            // 整個 mini player 點擊都展開全螢幕播放器；
            // IconButton 會自行攔截點擊，只觸發各自的播放控制事件。
            child: InkWell(
              onTap: () {
                logAnalyticsAction(MiniPlayerAction.openPlayer);
                ref.read(playerPageControllerProvider.notifier).open(context);
              },
              child: SizedBox(
                height: 68,
                child: Row(
                  children: [
                    const SizedBox(width: 16),
                    // 沒有封面或封面解不開時,顯示音符佔位圖。
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: SizedBox(
                        width: 48,
                        height: 48,
                        child: cover != null
                            ? CoverImage(image: cover, fallback: placeholder)
                            : placeholder,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      // 曲名 / 歌手區左右滑動切換上 / 下一首（帶跟手位移效果）；
                      // 點擊（無水平位移）仍由外層 InkWell 展開播放器。
                      child: SwipeTrackArea(
                        onPrevious: () {
                          logAnalyticsAction(MiniPlayerAction.swipePrevious);
                          audio.seekToPrevious();
                        },
                        onNext: () {
                          logAnalyticsAction(MiniPlayerAction.swipeNext);
                          audio.seekToNext();
                        },
                        child: Column(
                          // SwipeTrackArea 已撐滿列高，文字維持垂直置中。
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            MarqueeText(
                              title,
                              textAlign: TextAlign.start,
                              style: Theme.of(context).textTheme.titleMedium
                                  ?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: scheme.primary,
                                  ),
                            ),
                            if (artist.isNotEmpty) ...[
                              const SizedBox(height: 2),
                              Text(
                                artist,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: Theme.of(context).textTheme.bodySmall
                                    ?.copyWith(
                                      color: scheme.outline,
                                      fontWeight: FontWeight.w500,
                                    ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    MiniPositionText(audio: audio),
                    const SizedBox(width: 4),
                    MiniPlayPauseButton(audio: audio),
                    const SizedBox(width: 10),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
