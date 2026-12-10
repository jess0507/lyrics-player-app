import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:seek_player/features/library/models/folder_summary.dart';
import 'package:seek_player/features/music_list/models/track.dart';
import 'package:seek_player/features/music_list/providers/music_library.dart';
import 'package:seek_player/features/tools/providers/track_file_stats_provider.dart';

/// 整個音樂庫依所在目錄分組出的資料夾(名稱、曲目數、曲名預覽、最新加入時間),
/// 依名稱排序。只在音樂庫或檔案 stat 變動時重算,不隨畫面 rebuild 重算。
final folderSummariesProvider = Provider<List<FolderSummary>>((ref) {
  final tracks =
      ref.watch(musicLibraryProvider.select((l) => l.valueOrNull)) ??
      const <Track>[];
  final stats =
      ref.watch(trackFileStatsProvider.select((s) => s.valueOrNull)) ??
      const {};
  return summarizeFolders(tracks, stats);
});
