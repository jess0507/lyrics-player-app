import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:seek_player/features/lyrics/providers/track_lyrics_provider.dart';

/// 曲目是否有(非空的)歌詞;歌詞載入中視為沒有。
/// 只在「有 / 沒有」改變時通知,歌詞內容更新不會讓只看有無的畫面重建。
final trackHasLyricsProvider = Provider.autoDispose.family<bool, String>(
  (ref, trackId) => ref.watch(
    trackLyricsProvider(
      trackId,
    ).select((lyrics) => lyrics.valueOrNull?.isNotEmpty ?? false),
  ),
);
