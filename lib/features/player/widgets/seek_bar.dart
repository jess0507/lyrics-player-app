import 'package:flutter/material.dart';

import 'package:seek_player/core/analytics/analytics_events.dart';
import 'package:seek_player/core/analytics/analytics_reporter.dart';
import 'package:seek_player/core/audio/audio_player_service.dart';
import 'package:seek_player/shared/format.dart';

/// 滑桿 overlay 半徑;軌道左右會內縮這個距離,外層 padding 據此補到頁緣。
const _kOverlayRadius = 14.0;

/// 頁面左右留白,與封面、曲名對齊。
const _kPageInset = 24.0;

/// 播放進度條:沒有圓點的細軌道,已播放段變色,撐滿寬度可拖曳跳轉;
/// 目前位置 / 總長度以偏淡的小字放在軌道下方兩端。
class SeekBar extends StatelessWidget {
  const SeekBar({super.key, required this.audio, required this.enabled});

  final AudioPlayerService audio;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final timeStyle = theme.textTheme.bodySmall?.copyWith(
      color: scheme.outline,
      fontWeight: FontWeight.w500,
    );
    return StreamBuilder<PositionData>(
      stream: audio.positionDataStream,
      builder: (context, snapshot) {
        final data =
            snapshot.data ??
            const PositionData(Duration.zero, Duration.zero, Duration.zero);
        final total = data.duration.inMilliseconds.toDouble();
        final value = data.position.inMilliseconds
            .clamp(0, total == 0 ? 0 : total.toInt())
            .toDouble();
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: _kPageInset - _kOverlayRadius,
              ),
              child: SliderTheme(
                data: SliderTheme.of(context).copyWith(
                  trackHeight: 4,
                  // 預設軌道形狀會把已播放段畫粗 2px;改用等粗的版本,只靠顏色區分。
                  trackShape: const _UniformTrackShape(),
                  // 已播放段用調淡的主題色、未播放段更淡,靠深淺區分進度。
                  activeTrackColor: scheme.primary.withValues(alpha: 0.6),
                  inactiveTrackColor: scheme.primary.withValues(alpha: 0.16),
                  // 不畫進度圓點,拖曳時也不顯示圓形光暈;
                  // overlayShape 仍保留,軌道兩端的內縮與觸控範圍靠它決定。
                  thumbShape: SliderComponentShape.noThumb,
                  overlayColor: Colors.transparent,
                  overlayShape: const RoundSliderOverlayShape(
                    overlayRadius: _kOverlayRadius,
                  ),
                ),
                child: SizedBox(
                  // 預設 48 高會讓時間離軌道太遠;縮到 32 仍保有足夠的觸控高度。
                  height: 32,
                  child: Slider(
                    min: 0,
                    max: total <= 0 ? 1 : total,
                    value: total <= 0 ? 0 : value,
                    onChanged: enabled && total > 0
                        ? (v) => audio.seek(Duration(milliseconds: v.round()))
                        : null,
                    // 拖曳中 onChanged 高頻觸發,只在放開時記一次。
                    onChangeEnd: enabled && total > 0
                        ? (_) => logAnalyticsAction(PlayerAction.seekBarDrag)
                        : null,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: _kPageInset),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(formatDuration(data.position), style: timeStyle),
                  Text(formatDuration(data.duration), style: timeStyle),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

/// 已播放段與未播放段等粗的圓角軌道:預設的 [RoundedRectSliderTrackShape]
/// 會讓已播放段上下各多出 1px,這裡把額外高度歸零。
class _UniformTrackShape extends RoundedRectSliderTrackShape {
  const _UniformTrackShape();

  @override
  void paint(
    PaintingContext context,
    Offset offset, {
    required RenderBox parentBox,
    required SliderThemeData sliderTheme,
    required Animation<double> enableAnimation,
    required TextDirection textDirection,
    required Offset thumbCenter,
    Offset? secondaryOffset,
    bool isDiscrete = false,
    bool isEnabled = false,
    double additionalActiveTrackHeight = 0,
  }) {
    super.paint(
      context,
      offset,
      parentBox: parentBox,
      sliderTheme: sliderTheme,
      enableAnimation: enableAnimation,
      textDirection: textDirection,
      thumbCenter: thumbCenter,
      secondaryOffset: secondaryOffset,
      isDiscrete: isDiscrete,
      isEnabled: isEnabled,
      additionalActiveTrackHeight: 0,
    );
  }
}
