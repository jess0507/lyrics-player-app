import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:just_audio_background/just_audio_background.dart';

import 'package:seek_player/core/audio/audio_player_service.dart';

/// 目前播放佇列中正在播的曲目(通知列用的 [MediaItem]);沒有曲目時為 null。
///
/// 底層的 sequenceStateStream 在佇列、隨機順序、循環模式變動時都會送事件,
/// 這裡只在曲目(id / 曲名 / 演出者)真的換了才往下通知,畫面不必各自訂閱
/// 整個 stream。
final currentMediaItemProvider = StreamProvider<MediaItem?>((ref) {
  final audio = ref.watch(audioPlayerServiceProvider);
  return audio.player.sequenceStateStream
      .map((state) {
        final tag = state?.currentSource?.tag;
        return tag is MediaItem ? tag : null;
      })
      .distinct(
        (a, b) =>
            a?.id == b?.id && a?.title == b?.title && a?.artist == b?.artist,
      );
});
