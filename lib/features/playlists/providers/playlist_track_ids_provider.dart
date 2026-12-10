import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:seek_player/features/playlists/providers/playlists_provider.dart';

/// 單一播放清單的有序 trackId;清單不存在時為空。
///
/// playlistsProvider 在任何清單變動時都會整份重送(換歌記最近播放、
/// 記清單的最近播放時間…),這裡比對內容,只有這個清單的曲目真的變了
/// 才往下通知,其他清單的變動不會讓它的曲目列表重算。
class PlaylistTrackIds extends FamilyNotifier<List<String>, int> {
  @override
  List<String> build(int arg) {
    final playlists = ref.watch(playlistsProvider).valueOrNull ?? const [];
    return playlists.where((p) => p.id == arg).firstOrNull?.trackIds ??
        const [];
  }

  @override
  bool updateShouldNotify(List<String> previous, List<String> next) =>
      !listEquals(previous, next);
}

final playlistTrackIdsProvider =
    NotifierProvider.family<PlaylistTrackIds, List<String>, int>(
      PlaylistTrackIds.new,
    );
