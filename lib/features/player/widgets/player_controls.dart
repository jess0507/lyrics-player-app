import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:seek_player/core/analytics/analytics_events.dart';
import 'package:seek_player/core/analytics/analytics_reporter.dart';
import 'package:seek_player/core/audio/audio_player_service.dart';
import 'package:seek_player/l10n/app_localizations.dart';
import 'package:seek_player/features/player/widgets/play_pause_button.dart';
import 'package:seek_player/features/player/widgets/seek_hold_button.dart';
import 'package:seek_player/gen/assets.gen.dart';
import 'package:seek_player/shared/providers/settings_controller.dart';
import 'package:seek_player/shared/widgets/svg_icon.dart';

/// 播放控制區：主控制列（切歌、快進退、播放）與次控制列（隨機、速度、循環）。
/// 快進 / 快退的單次步進秒數來自設定,可在播放速度面板中調整。
class PlayerControls extends ConsumerWidget {
  const PlayerControls({super.key, required this.audio, required this.enabled});

  final AudioPlayerService audio;
  final bool enabled;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final stepSeconds = ref.watch(
      settingsControllerProvider.select((s) => s.seekStepSeconds),
    );
    final seekStep = Duration(seconds: stepSeconds);
    final primary = Theme.of(context).colorScheme.primary;
    return Column(
      children: [
        // 主控制列:上一首、快退、播放/暫停、快進、下一首。
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            IconButton(
              iconSize: 40,
              color: primary,
              onPressed: enabled
                  ? () {
                      logAnalyticsAction(PlayerAction.skipPrevious);
                      audio.seekToPrevious();
                    }
                  : null,
              icon: SvgIcon(Assets.icon.skipBack),
            ),
            SeekHoldButton(
              audio: audio,
              enabled: enabled,
              delta: -seekStep,
              icon: SvgIcon(Assets.icon.rewindLeft),
              tooltip: l10n.player_rewind(stepSeconds),
            ),
            PlayPauseButton(audio: audio, enabled: enabled),
            SeekHoldButton(
              audio: audio,
              enabled: enabled,
              delta: seekStep,
              icon: SvgIcon(Assets.icon.rewindRight),
              tooltip: l10n.player_forward(stepSeconds),
            ),
            IconButton(
              iconSize: 40,
              color: primary,
              onPressed: enabled
                  ? () {
                      logAnalyticsAction(PlayerAction.skipNext);
                      audio.seekToNext();
                    }
                  : null,
              icon: SvgIcon(Assets.icon.skipForward),
            ),
          ],
        ),
      ],
    );
  }
}
