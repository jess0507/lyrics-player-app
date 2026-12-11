import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

import 'package:seek_player/core/analytics/analytics_events.dart';
import 'package:seek_player/core/analytics/analytics_reporter.dart';
import 'package:seek_player/core/audio/audio_player_service.dart';
import 'package:seek_player/gen/assets.gen.dart';

/// 播放 / 暫停按鈕，載入來源時顯示轉圈進度。
class PlayPauseButton extends StatelessWidget {
  const PlayPauseButton({
    super.key,
    required this.audio,
    required this.enabled,
  });

  final AudioPlayerService audio;
  final bool enabled;

  /// 固定外框尺寸，避免載入轉圈與按鈕切換時大小跳動。
  static const _kSize = 80.0;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: _kSize,
      child: StreamBuilder<PlayerState>(
        stream: audio.playerStateStream,
        builder: (context, snapshot) {
          final state = snapshot.data;
          final processing = state?.processingState;
          final playing = state?.playing ?? false;

          // 只在 loading(載入來源)顯示 spinner;buffering 多半是 seek 後的
          // 瞬間狀態,換成 spinner 會讓按鈕閃爍跳動。
          if (processing == ProcessingState.loading) {
            return const Center(child: CircularProgressIndicator());
          }
          return Center(
            // 不加圓形底色:直接以主題色的圓角大圖示呈現。
            child: IconButton(
              iconSize: 64,
              color: Theme.of(context).colorScheme.primary,
              onPressed: !enabled
                  ? null
                  : () {
                      logAnalyticsAction(PlayerAction.playPause);
                      playing ? audio.pause() : audio.play();
                    },
              icon: playing
                  ? const Icon(Icons.pause_rounded)
                  : const _PlayIcon(),
            ),
          );
        },
      ),
    );
  }
}

/// 播放圖示:自訂的圓角三角形 SVG,顏色跟隨所在 [IconButton] 的 [IconTheme]。
///
/// 這個圖形幾乎填滿畫框,比 Material 圖示的佔比大,所以畫得比 icon 外框小,
/// 視覺大小才會與暫停圖示相當;外框仍維持 icon 尺寸,切換時按鈕不跳動。
class _PlayIcon extends StatelessWidget {
  const _PlayIcon();

  /// 圖形相對於 icon 外框的比例。
  static const _kScale = 0.7;

  @override
  Widget build(BuildContext context) {
    final iconTheme = IconTheme.of(context);
    final size = iconTheme.size ?? 24;
    return SizedBox.square(
      dimension: size,
      child: Center(
        child: Assets.icon.play.svg(
          width: size * _kScale,
          height: size * _kScale,
          colorFilter: ColorFilter.mode(
            iconTheme.color ?? Theme.of(context).colorScheme.primary,
            BlendMode.srcIn,
          ),
        ),
      ),
    );
  }
}
