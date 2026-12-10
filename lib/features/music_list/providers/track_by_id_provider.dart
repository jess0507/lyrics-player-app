import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:seek_player/features/music_list/models/track.dart';
import 'package:seek_player/features/music_list/providers/tracks_by_id_provider.dart';

/// 依 trackId 取音樂庫中的曲目;對不到(來源檔已移除 / 尚未掃描到)回 null。
final trackByIdProvider = Provider.autoDispose.family<Track?, String>(
  (ref, trackId) =>
      ref.watch(tracksByIdProvider.select((byId) => byId[trackId])),
);
