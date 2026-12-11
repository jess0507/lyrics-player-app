import 'package:flutter/material.dart';
import 'package:seek_player/gen/assets.gen.dart';

/// 播放器中央的專輯封面佔位圖。
class PlayerArtwork extends StatelessWidget {
  const PlayerArtwork({super.key, required this.active});

  final bool active;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return AspectRatio(
      aspectRatio: 1,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          color: scheme.surfaceContainerHighest,
        ),
        child: Center(
          child: Assets.icon.music.svg(
            width: 120,
            height: 120,
            colorFilter: ColorFilter.mode(
              // 大面積圖示調淡,避免搶過下方的曲名與控制鍵。
              (active ? scheme.primary : scheme.outline).withValues(alpha: 0.6),
              BlendMode.srcIn,
            ),
          ),
        ),
      ),
    );
  }
}
