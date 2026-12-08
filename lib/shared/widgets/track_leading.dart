import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:seek_player/core/audio/audio_player_service.dart';
import 'package:seek_player/features/cover/providers/track_artwork_provider.dart';
import 'package:seek_player/gen/assets.gen.dart';
import 'package:seek_player/shared/widgets/cover_image.dart';
import 'package:seek_player/shared/widgets/playing_indicator.dart';

/// 曲目清單每列的 leading:預設顯示曲目封面縮圖(自訂封面優先,無自訂時
/// 退回音檔內嵌封面),查無封面或封面解不開時退回 [Assets.icon.music] 佔位圖。
/// [isCurrent] 時在縮圖上疊一層暗幕與跳動的播放指示器。
/// 供音樂清單與播放清單等各列共用。
class TrackLeading extends ConsumerWidget {
  const TrackLeading({
    super.key,
    required this.trackId,
    required this.isCurrent,
    required this.audio,
    required this.color,
  });

  final String trackId;
  final bool isCurrent;
  final AudioPlayerService audio;
  final Color color;

  /// 縮圖邊長。
  static const double size = 56;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = Theme.of(context).colorScheme;
    final cover = ref.watch(trackArtworkProvider(trackId)).valueOrNull;
    final placeholder = ColoredBox(
      color: scheme.surfaceContainerHighest,
      child: Center(
        child: Assets.icon.music.svg(
          width: 26,
          height: 26,
          colorFilter: ColorFilter.mode(
            // 播放中佔位圖示退到指示器後面,調淡避免兩者打架。
            scheme.outline.withValues(alpha: isCurrent ? 0.4 : 1),
            BlendMode.srcIn,
          ),
        ),
      ),
    );
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: SizedBox(
        width: size,
        height: size,
        child: Stack(
          fit: StackFit.expand,
          children: [
            cover != null
                ? CoverImage(image: cover, fallback: placeholder)
                : placeholder,
            if (isCurrent) ...[
              // 有封面時壓一層暗幕,指示器才看得清楚;佔位圖本身夠素,不必再壓。
              if (cover != null)
                ColoredBox(color: scheme.scrim.withValues(alpha: 0.45)),
              Center(
                child: PlayingTrackLeading(
                  audio: audio,
                  // 封面上固定用白色才壓得住任意圖片;佔位圖上跟著主題色。
                  color: cover != null ? Colors.white : color,
                  size: 22,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
