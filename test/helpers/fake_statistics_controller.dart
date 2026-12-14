import 'package:seek_player/features/profile/statistics/models/daily_track_stat_entity.dart';
import 'package:seek_player/features/profile/statistics/services/statistics_service.dart';

/// 測試用統計 controller:統計放在記憶體,不開資料庫。
/// 只支援畫面會用到的讀取與 [reset];其餘寫入方法仍會去碰資料庫,
/// 用到時再補。
class FakeStatisticsController extends StatisticsController {
  FakeStatisticsController([this._initial = const []]);

  final List<DailyTrackStatEntity> _initial;

  /// [reset] 被呼叫的次數。
  int resetCount = 0;

  @override
  StatisticsData build() =>
      StatisticsData([..._initial]..sort((a, b) => a.day.compareTo(b.day)));

  @override
  Future<void> ensureLoaded() async {}

  @override
  Future<void> reset() async {
    resetCount++;
    state = const StatisticsData([]);
  }
}
