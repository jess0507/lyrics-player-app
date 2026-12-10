import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:seek_player/features/playlists/providers/playlist_track_ids_provider.dart';

/// 單一播放清單已加入的 trackId 集合(「增加項目」頁判斷每列是否已加入用)。
final playlistTrackIdSetProvider = Provider.autoDispose
    .family<Set<String>, int>(
      (ref, playlistId) =>
          ref.watch(playlistTrackIdsProvider(playlistId)).toSet(),
    );
