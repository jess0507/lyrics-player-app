import 'package:seek_player/features/library/models/folder_summary.dart';
import 'package:seek_player/features/music_list/models/track.dart';
import 'package:seek_player/features/tools/models/track_sort.dart';

/// 選曲清單的畫面狀態:工具列目前的篩選條件,以及套用後要顯示的內容。
class TrackPickerState {
  const TrackPickerState({
    required this.sourceCount,
    required this.folders,
    required this.folder,
    required this.sort,
    required this.query,
    required this.visibleTracks,
  });

  /// 篩選前的曲目總數(資料夾下拉「全部」的數量;0 即來源為空)。
  final int sourceCount;

  /// 來源曲目分出的資料夾,依名稱排序。
  final List<FolderSummary> folders;

  /// 目前篩選的資料夾路徑;null 代表全部。
  final String? folder;

  final TrackSort sort;

  /// 搜尋字(已 trim、轉小寫);空字串為未搜尋。
  final String query;

  /// 依資料夾、搜尋字篩選並排序後要顯示的曲目。
  final List<Track> visibleTracks;

  /// 顯示內容是否等於來源的完整順序(清單順序排序、全部資料夾、未搜尋);
  /// 只有此時才能拖曳排序。
  bool get isFullOrder =>
      sort.field == TrackSortField.custom && folder == null && query.isEmpty;
}
