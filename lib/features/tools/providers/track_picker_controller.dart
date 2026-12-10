import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:seek_player/features/library/models/folder_summary.dart';
import 'package:seek_player/features/library/providers/folder_summaries_provider.dart';
import 'package:seek_player/features/music_list/models/track.dart';
import 'package:seek_player/features/music_list/models/track_query.dart';
import 'package:seek_player/features/music_list/providers/music_library.dart';
import 'package:seek_player/features/playlists/models/track_folder.dart';
import 'package:seek_player/features/playlists/providers/playlist_add_candidates_provider.dart';
import 'package:seek_player/features/playlists/providers/playlist_tracks_provider.dart';
import 'package:seek_player/features/tools/models/track_picker_source.dart';
import 'package:seek_player/features/tools/models/track_picker_state.dart';
import 'package:seek_player/features/tools/models/track_sort.dart';
import 'package:seek_player/features/tools/providers/track_file_stats_provider.dart';
import 'package:seek_player/features/tools/providers/track_play_stats_provider.dart';

/// 選曲清單(工具選曲頁、播放清單的「增加項目」/「編輯播放清單」頁)的狀態:
/// 保存工具列的資料夾 / 搜尋 / 排序條件,算好要顯示的資料夾與曲目再設成 state,
/// 頁面只負責畫。
///
/// 資料夾分組與排序只在來源曲目、檔案 stat、播放紀錄或排序設定變動時重算;
/// 切換資料夾、輸入搜尋字只對排好的清單做過濾。頁面關閉後條件隨之釋放。
class TrackPickerController
    extends AutoDisposeFamilyNotifier<TrackPickerState, TrackPickerSource> {
  String? _folder;
  TrackSort? _sort;
  var _query = '';

  /// 來源曲目依 [_effectiveSort] 排好的完整清單。
  var _sorted = const <Track>[];
  var _folders = const <FolderSummary>[];

  /// 「編輯播放清單」預設依清單順序(可拖曳);其餘依加入時間。
  TrackSort get _effectiveSort =>
      _sort ??
      (arg.kind == TrackPickerSourceKind.playlistTracks
          ? const TrackSort(field: TrackSortField.custom)
          : const TrackSort());

  @override
  TrackPickerState build(TrackPickerSource arg) {
    final source = _watchSource();
    final stats =
        ref.watch(trackFileStatsProvider.select((s) => s.valueOrNull)) ??
        const {};
    final plays = ref.watch(trackPlayStatsProvider);
    // 來源是整個音樂庫時,資料夾分組與「媒體庫 › 資料夾」共用同一份結果。
    _folders = arg.kind == TrackPickerSourceKind.library
        ? ref.watch(folderSummariesProvider)
        : summarizeFolders(source, stats);
    _sorted = _effectiveSort.apply(source, stats, plays);
    return _compose();
  }

  List<Track> _watchSource() => switch (arg.kind) {
    TrackPickerSourceKind.library =>
      ref.watch(musicLibraryProvider.select((l) => l.valueOrNull)) ??
          const <Track>[],
    // 只列音樂庫找得到的曲目(檔案已刪除者略過)。
    TrackPickerSourceKind.playlistTracks => ref.watch(
      playlistTracksProvider(arg.playlistId!),
    ),
    TrackPickerSourceKind.playlistCandidates => ref.watch(
      playlistAddCandidatesProvider(arg.playlistId!),
    ),
  };

  /// 篩選資料夾;null 代表全部。
  void setFolder(String? path) {
    if (path == _folder) return;
    _folder = path;
    state = _compose();
  }

  /// 設定搜尋字(原始輸入即可,這裡會 trim 並轉小寫)。
  void setQuery(String query) {
    final normalized = query.trim().toLowerCase();
    if (normalized == _query) return;
    _query = normalized;
    state = _compose();
  }

  void setSort(TrackSort sort) {
    _sort = sort;
    // 排序改了才需要重排;重跑 build 取目前的來源與統計。
    ref.invalidateSelf();
  }

  TrackPickerState _compose() {
    // 重新掃描 / 移除曲目後選中的資料夾可能已不存在,視為全部。
    final folder = _folders.any((f) => f.folder.path == _folder)
        ? _folder
        : null;
    final query = _query;
    return TrackPickerState(
      sourceCount: _sorted.length,
      folders: _folders,
      folder: folder,
      sort: _effectiveSort,
      query: query,
      visibleTracks: folder == null && query.isEmpty
          ? _sorted
          : [
              for (final t in _sorted)
                if ((folder == null ||
                        TrackFolder.dirOf(t.filePath) == folder) &&
                    t.matchesQuery(query))
                  t,
            ],
    );
  }
}

final trackPickerControllerProvider = NotifierProvider.autoDispose
    .family<TrackPickerController, TrackPickerState, TrackPickerSource>(
      TrackPickerController.new,
    );
