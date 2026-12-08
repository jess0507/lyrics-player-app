import 'package:flutter/material.dart';

import 'package:seek_player/core/audio/audio_player_service.dart';

/// Mini player 播放鍵外圈的圓形進度環，反映目前播放位置。
///
/// 撐滿父層大小；[indeterminate] 為 true 時(載入來源中)改為轉圈。
class MiniProgressRing extends StatelessWidget {
  const MiniProgressRing({
    super.key,
    required this.audio,
    this.indeterminate = false,
  });

  final AudioPlayerService audio;

  final bool indeterminate;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    // 底環用調淡的主題色，未播放的部分仍看得出是一個圓框。
    final trackColor = scheme.primary.withValues(alpha: 0.25);

    if (indeterminate) {
      return CircularProgressIndicator(
        strokeWidth: 2,
        strokeCap: StrokeCap.round,
        backgroundColor: trackColor,
        color: scheme.primary,
      );
    }
    return StreamBuilder<PositionData>(
      stream: audio.positionDataStream,
      builder: (context, snapshot) {
        final data = snapshot.data;
        final duration = data?.duration ?? Duration.zero;
        final position = data?.position ?? Duration.zero;
        final value = duration.inMilliseconds > 0
            ? (position.inMilliseconds / duration.inMilliseconds).clamp(
                0.0,
                1.0,
              )
            : 0.0;
        return CircularProgressIndicator(
          value: value,
          strokeWidth: 2,
          strokeCap: StrokeCap.round,
          backgroundColor: trackColor,
          color: scheme.primary,
        );
      },
    );
  }
}
