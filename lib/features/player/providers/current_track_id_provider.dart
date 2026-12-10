import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:seek_player/features/player/providers/current_media_item_provider.dart';

/// 目前播放曲目的 trackId;沒有曲目時為 null。
/// 清單的每一列用 `select((id) => id == trackId)` 訂閱,換歌時只有
/// 「原本播放中」與「新播放中」兩列重建。
final currentTrackIdProvider = Provider<String?>(
  (ref) => ref.watch(currentMediaItemProvider).valueOrNull?.id,
);
