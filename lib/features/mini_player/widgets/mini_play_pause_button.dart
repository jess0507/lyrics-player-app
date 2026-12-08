import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

import 'package:seek_player/core/analytics/analytics_events.dart';
import 'package:seek_player/core/analytics/analytics_reporter.dart';
import 'package:seek_player/core/audio/audio_player_service.dart';
import 'package:seek_player/features/mini_player/widgets/mini_play_pause_icon.dart';
import 'package:seek_player/features/mini_player/widgets/mini_progress_ring.dart';
import 'package:seek_player/l10n/app_localizations.dart';

/// 進度環的直徑。
const _ringSize = 36.0;

/// Mini player 的播放 / 暫停按鈕：圓形進度環包著圓角圖示，
/// 載入來源時外環改為轉圈。
class MiniPlayPauseButton extends StatelessWidget {
  const MiniPlayPauseButton({super.key, required this.audio});

  final AudioPlayerService audio;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return StreamBuilder<PlayerState>(
      stream: audio.playerStateStream,
      builder: (context, snapshot) {
        final state = snapshot.data;
        final processing = state?.processingState;
        final playing = state?.playing ?? false;

        // 只在 loading(載入來源)顯示 spinner;buffering 多半是 seek 後的
        // 瞬間狀態,換成 spinner 會讓按鈕閃爍跳動。
        if (processing == ProcessingState.loading) {
          // 載入中的 spinner 不是按鈕，吞掉點擊避免穿透到外層 InkWell 觸發展開。
          return GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () {},
            child: SizedBox(
              width: 48,
              height: 48,
              child: Center(
                child: SizedBox(
                  width: _ringSize,
                  height: _ringSize,
                  child: MiniProgressRing(audio: audio, indeterminate: true),
                ),
              ),
            ),
          );
        }
        // 進度環 + 主題色圖示，跟著使用者選的 seed color 變。
        return IconButton(
          tooltip: playing ? l10n.player_pause : l10n.player_play,
          padding: const EdgeInsets.all(4),
          constraints: const BoxConstraints.tightFor(width: 48, height: 48),
          color: Theme.of(context).colorScheme.primary,
          onPressed: () {
            logAnalyticsAction(MiniPlayerAction.playPause);
            playing ? audio.pause() : audio.play();
          },
          icon: SizedBox(
            width: _ringSize,
            height: _ringSize,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Positioned.fill(child: MiniProgressRing(audio: audio)),
                MiniPlayPauseIcon(playing: playing),
              ],
            ),
          ),
        );
      },
    );
  }
}
