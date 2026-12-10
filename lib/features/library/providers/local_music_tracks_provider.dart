import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:seek_player/features/library/providers/local_music_sort_controller.dart';
import 'package:seek_player/features/music_list/models/track.dart';
import 'package:seek_player/features/music_list/providers/music_library.dart';
import 'package:seek_player/features/playlists/models/track_folder.dart';
import 'package:seek_player/features/tools/providers/track_file_stats_provider.dart';
import 'package:seek_player/features/tools/providers/track_play_stats_provider.dart';

/// 本地音樂曲目清單要顯示的曲目,已依 localMusicSortProvider 記下的排序排好。
/// 參數為資料夾路徑:null 為全部曲目(「媒體庫」的本地音樂區塊),帶值時只留
/// 該目錄的曲目(資料夾頁)。只在音樂庫、檔案 stat、播放紀錄或排序設定變動時
/// 重算。
final localMusicTracksProvider = Provider.autoDispose
    .family<List<Track>, String?>((ref, folderPath) {
      final all =
          ref.watch(musicLibraryProvider.select((l) => l.valueOrNull)) ??
          const <Track>[];
      final tracks = folderPath == null
          ? all
          : [
              for (final t in all)
                if (TrackFolder.dirOf(t.filePath) == folderPath) t,
            ];
      if (tracks.isEmpty) return const [];
      final stats =
          ref.watch(trackFileStatsProvider.select((s) => s.valueOrNull)) ??
          const {};
      final plays = ref.watch(trackPlayStatsProvider);
      final sort = ref.watch(localMusicSortProvider(folderPath));
      return sort.apply(tracks, stats, plays);
    });
