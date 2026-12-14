import 'package:seek_player/features/tools/services/track_file_matcher.dart';

/// 測試用的「從檔案挑選」:不開系統選檔器,直接回 [result]。
class FakeTrackFileMatcher implements TrackFileMatcher {
  /// 下一次選檔的結果;預設為使用者取消。
  TrackFileMatch result = const TrackFileCancelled();

  /// 選檔器被開啟的次數。
  int pickCount = 0;

  @override
  Future<TrackFileMatch> pickAndMatch() async {
    pickCount++;
    return result;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => throw UnimplementedError(
    'FakeTrackFileMatcher 尚未實作 ${invocation.memberName}',
  );
}
