/// 選曲清單(資料夾 / 搜尋 / 排序工具列 + 曲目)的曲目來源。
enum TrackPickerSourceKind {
  /// 整個音樂庫(工具的選曲頁)。
  library,

  /// 播放清單已加入的曲目,依清單順序(「編輯播放清單」頁)。
  playlistTracks,

  /// 進頁當下尚未加入播放清單的曲目快照(「增加項目」頁)。
  playlistCandidates,
}

/// trackPickerControllerProvider 的 key:來源種類 + 播放清單 id
/// ([TrackPickerSourceKind.library] 時為 null)。
typedef TrackPickerSource = ({TrackPickerSourceKind kind, int? playlistId});
