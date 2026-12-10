import 'package:seek_player/features/music_list/models/track.dart';
import 'package:seek_player/features/playlists/models/track_folder.dart';
import 'package:seek_player/features/tools/models/track_file_stat.dart';

/// 資料夾卡片預覽的曲名數量上限。
const kFolderPreviewCount = 2;

/// 一個資料夾在清單 / 下拉選單上要顯示的內容:資料夾本身、曲名預覽,
/// 以及其中最新一首的加入時間(顯示日期與排序用)。
class FolderSummary {
  const FolderSummary({
    required this.folder,
    required this.previewTitles,
    required this.latestAdded,
  });

  final TrackFolder folder;

  /// 依曲名(不分大小寫)排序後的前 [kFolderPreviewCount] 首曲名。
  final List<String> previewTitles;

  /// 資料夾內最新檔案的修改時間;都沒有 stat 時為 null。
  final DateTime? latestAdded;
}

/// 把 [tracks] 依所在目錄分組成 [FolderSummary],依資料夾名稱(不分大小寫)
/// 排序,同名的再依路徑。整份曲目只走一趟:曲名預覽只留最前面的
/// [kFolderPreviewCount] 首,不需要把每個資料夾的曲名全部排序。
List<FolderSummary> summarizeFolders(
  List<Track> tracks,
  Map<String, TrackFileStat> stats,
) {
  final builders = <String, _FolderBuilder>{};
  for (final track in tracks) {
    final builder = builders.putIfAbsent(
      TrackFolder.dirOf(track.filePath),
      _FolderBuilder.new,
    );
    builder.count++;
    builder.addTitle(track.title);
    final modified = stats[track.filePath]?.modified;
    final latest = builder.latest;
    if (modified != null && (latest == null || modified.isAfter(latest))) {
      builder.latest = modified;
    }
  }
  final summaries = [
    for (final MapEntry(key: path, value: builder) in builders.entries)
      (
        sortKey: TrackFolder.nameOf(path).toLowerCase(),
        summary: FolderSummary(
          folder: TrackFolder(
            path: path,
            name: TrackFolder.nameOf(path),
            trackCount: builder.count,
          ),
          previewTitles: [for (final entry in builder.titles) entry.title],
          latestAdded: builder.latest,
        ),
      ),
  ];
  summaries.sort((a, b) {
    final byName = a.sortKey.compareTo(b.sortKey);
    return byName != 0
        ? byName
        : a.summary.folder.path.compareTo(b.summary.folder.path);
  });
  return [for (final entry in summaries) entry.summary];
}

class _FolderBuilder {
  int count = 0;
  DateTime? latest;

  /// 目前最前面的幾首曲名(已排序),最多 [kFolderPreviewCount] 首。
  final titles = <({String key, String title})>[];

  void addTitle(String title) {
    final key = title.toLowerCase();
    var i = titles.length;
    while (i > 0 && key.compareTo(titles[i - 1].key) < 0) {
      i--;
    }
    if (i >= kFolderPreviewCount) return;
    titles.insert(i, (key: key, title: title));
    if (titles.length > kFolderPreviewCount) titles.removeLast();
  }
}
