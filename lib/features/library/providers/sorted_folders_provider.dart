import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:seek_player/features/library/models/folder_summary.dart';
import 'package:seek_player/features/library/models/library_section.dart';
import 'package:seek_player/features/library/providers/collection_sort_controller.dart';
import 'package:seek_player/features/library/providers/folder_last_played_controller.dart';
import 'package:seek_player/features/library/providers/folder_summaries_provider.dart';

/// 「媒體庫 › 資料夾」要顯示的資料夾卡片,已依使用者選的排序
/// (collectionSortProvider)排好。排序值相同的資料夾維持名稱順序。
/// 只在資料夾內容、排序設定或最近播放紀錄變動時重排。
final sortedFoldersProvider = Provider<List<FolderSummary>>((ref) {
  final summaries = ref.watch(folderSummariesProvider);
  final lastPlayed = ref.watch(folderLastPlayedProvider);
  final sort = ref.watch(collectionSortProvider(LibrarySection.folders));
  return sort.apply(
    summaries,
    timeAdded: (s) => s.latestAdded,
    lastPlayed: (s) => lastPlayed[s.folder.path],
    name: (s) => s.folder.name,
  );
});
