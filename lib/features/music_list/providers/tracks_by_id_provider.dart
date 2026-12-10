import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:seek_player/features/music_list/models/track.dart';
import 'package:seek_player/features/music_list/providers/music_library.dart';

/// 音樂庫的 trackId → [Track] 索引;音樂庫載入中 / 尚未掃描時為空。
/// 各種「把 trackId 對回曲目」的 provider 共用這一份,只在音樂庫變動時重建,
/// 不必各自掃一次整個音樂庫。
final tracksByIdProvider = Provider<Map<String, Track>>((ref) {
  final tracks =
      ref.watch(musicLibraryProvider.select((l) => l.valueOrNull)) ??
      const <Track>[];
  return {for (final t in tracks) t.trackId: t};
});
