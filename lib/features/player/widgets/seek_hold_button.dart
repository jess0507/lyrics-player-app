import 'dart:async';

import 'package:flutter/material.dart';

import 'package:seek_player/core/analytics/analytics_events.dart';
import 'package:seek_player/core/analytics/analytics_reporter.dart';
import 'package:seek_player/core/audio/audio_player_service.dart';

/// 快進 / 快退按鈕：點擊一下步進 [delta]，持續長按時每 300ms 連續步進。
class SeekHoldButton extends StatefulWidget {
  const SeekHoldButton({
    super.key,
    required this.audio,
    required this.enabled,
    required this.delta,
    required this.icon,
    required this.tooltip,
  });

  final AudioPlayerService audio;
  final bool enabled;
  final Duration delta;

  /// 按鈕圖示(通常為 [SvgIcon])。
  final Widget icon;
  final String tooltip;

  @override
  State<SeekHoldButton> createState() => _SeekHoldButtonState();
}

class _SeekHoldButtonState extends State<SeekHoldButton> {
  Timer? _timer;

  /// 正向步進為快進,反之為快退。
  bool get _forward => widget.delta > Duration.zero;

  void _startRepeat() {
    // 只在長按開始時記一次,不在重複步進的 timer 裡記。
    logAnalyticsAction(
      _forward ? PlayerAction.seekHoldForward : PlayerAction.seekHoldBackward,
      option: widget.delta.inSeconds.abs(),
    );
    _timer?.cancel();
    _timer = Timer.periodic(
      const Duration(milliseconds: 300),
      (_) => widget.audio.seekRelative(widget.delta),
    );
  }

  void _stopRepeat() {
    _timer?.cancel();
    _timer = null;
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onLongPress: widget.enabled ? _startRepeat : null,
      onLongPressUp: _stopRepeat,
      child: IconButton(
        iconSize: 40,
        color: Theme.of(context).colorScheme.primary,
        tooltip: widget.tooltip,
        onPressed: widget.enabled
            ? () {
                logAnalyticsAction(
                  _forward
                      ? PlayerAction.seekForward
                      : PlayerAction.seekBackward,
                  option: widget.delta.inSeconds.abs(),
                );
                widget.audio.seekRelative(widget.delta);
              }
            : null,
        icon: widget.icon,
      ),
    );
  }
}
