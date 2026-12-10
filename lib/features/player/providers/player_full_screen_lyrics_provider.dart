import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:seek_player/features/lyrics/providers/track_has_lyrics_provider.dart';
import 'package:seek_player/features/player/providers/current_track_id_provider.dart';
import 'package:seek_player/shared/models/player_default_tab.dart';
import 'package:seek_player/shared/providers/settings_controller.dart';

/// 播放頁是否以滿版歌詞呈現:有曲目、預設分頁為滿版歌詞,且該曲有歌詞。
final playerFullScreenLyricsProvider = Provider.autoDispose<bool>((ref) {
  final trackId = ref.watch(currentTrackIdProvider);
  if (trackId == null) return false;
  final tab = ref.watch(
    settingsControllerProvider.select((s) => s.playerDefaultTab),
  );
  if (tab != PlayerDefaultTab.fullScreenLyrics) return false;
  return ref.watch(trackHasLyricsProvider(trackId));
});
