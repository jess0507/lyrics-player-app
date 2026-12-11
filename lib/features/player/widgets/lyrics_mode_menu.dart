import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:seek_player/core/audio/audio_player_service.dart';
import 'package:seek_player/features/player/widgets/player_menu_sheet.dart';

/// 歌詞滿版模式下的 AppBar「更多」按鈕。以 bottom sheet 開啟與次控制列
/// 相同的選單([showPlayerMenuSheet]),另外補上滿版模式看不到的次控制列
/// 功能(播放模式、分享)與最上方的「退出滿版歌詞」。
class LyricsModeMenu extends ConsumerWidget {
  const LyricsModeMenu({
    super.key,
    required this.audio,
    required this.trackId,
    required this.title,
  });

  final AudioPlayerService audio;
  final String trackId;
  final String title;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return IconButton(
      tooltip: MaterialLocalizations.of(context).showMenuTooltip,
      color: Theme.of(context).colorScheme.outline,
      icon: const Icon(Icons.more_vert_rounded),
      onPressed: () => showPlayerMenuSheet(
        context,
        ref,
        audio: audio,
        trackId: trackId,
        title: title,
        lyricsMode: true,
      ),
    );
  }
}
