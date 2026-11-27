import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:just_audio_background/just_audio_background.dart';
import 'package:seek_player/core/audio/audio_player_service.dart';
import 'package:seek_player/features/bookmarks/models/bookmark_item.dart';
import 'package:seek_player/features/music_list/models/track.dart';
import 'package:seek_player/features/player/providers/playback_controller.dart';
import 'package:seek_player/features/player/providers/player_page_controller.dart';

/// 從書籤 [item] 的位置播放並開啟播放頁。
///
/// 佇列為 [items] 中的曲目(同曲多個書籤只留第一次出現,保持列表順序)。
/// 書籤曲目已是目前曲目時不重新載入,只 seek 到書籤位置。
Future<void> openBookmark(
  BuildContext context,
  WidgetRef ref,
  List<BookmarkItem> items,
  BookmarkItem item,
) async {
  final audio = ref.read(audioPlayerServiceProvider);
  final player = audio.player;
  final tag = player.sequenceState?.currentSource?.tag;
  final currentId = tag is MediaItem ? tag.id : null;
  final position = item.bookmark.position;
  if (currentId == item.track.trackId) {
    await player.seek(position);
    // play() 要到播完 / 暫停才完成,不 await。
    if (!player.playing) unawaited(audio.play());
  } else {
    final seen = <String>{};
    final queue = <Track>[
      for (final i in items)
        if (seen.add(i.track.trackId)) i.track,
    ];
    final index = queue.indexWhere((t) => t.trackId == item.track.trackId);
    final ok = await ref
        .read(playbackControllerProvider)
        .playTracksAt(queue, index, initialPosition: position);
    if (!ok) return;
  }
  if (!context.mounted) return;
  await ref.read(playerPageControllerProvider.notifier).open(context);
}
