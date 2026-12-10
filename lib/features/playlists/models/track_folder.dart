/// 依 Track.filePath 所在目錄分組出的資料夾,供本地音樂快速篩選。
/// 分組見 summarizeFolders。
class TrackFolder {
  const TrackFolder({
    required this.path,
    required this.name,
    required this.trackCount,
  });

  /// 目錄完整路徑,作為篩選的識別鍵(不同位置的同名資料夾各自獨立)。
  final String path;

  /// 顯示用名稱:目錄的最後一段。
  final String name;

  final int trackCount;

  /// 取檔案路徑的上層目錄;沒有分隔符時回傳空字串。
  static String dirOf(String filePath) {
    final i = filePath.lastIndexOf('/');
    return i <= 0 ? '' : filePath.substring(0, i);
  }

  /// 目錄路徑的顯示名稱:最後一段;根目錄(空字串)顯示為 `/`。
  static String nameOf(String dirPath) =>
      dirPath.isEmpty ? '/' : dirPath.substring(dirPath.lastIndexOf('/') + 1);
}
