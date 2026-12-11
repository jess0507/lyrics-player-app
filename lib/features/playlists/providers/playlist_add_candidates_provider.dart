import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:seek_player/features/music_list/models/track.dart';
import 'package:seek_player/features/music_list/providers/music_library.dart';
import 'package:seek_player/features/playlists/providers/playlists_provider.dart';

/// 進入「新增歌曲」頁當下,音樂庫中尚未加入該播放清單的曲目快照。
/// 刻意用 read 而非 watch:頁面開著的期間固定不變,使用者在同一份清單裡
/// 勾選 / 取消勾選(頁面內暫存,確認後才寫入),項目不會中途消失。
/// 頁面關閉後自動釋放,下次進頁重新取快照。
final playlistAddCandidatesProvider = Provider.autoDispose
    .family<List<Track>, int>((ref, playlistId) {
      final tracks =
          ref.read(musicLibraryProvider).valueOrNull ?? const <Track>[];
      final playlist = (ref.read(playlistsProvider).valueOrNull ?? const [])
          .where((p) => p.id == playlistId)
          .firstOrNull;
      final addedIds = playlist?.trackIds.toSet() ?? const <String>{};
      return [
        for (final t in tracks)
          if (!addedIds.contains(t.trackId)) t,
      ];
    });
