import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:seek_player/core/storage/app_database.dart';
import 'package:seek_player/core/storage/app_database_provider.dart';
import 'package:seek_player/core/storage/entity_companions.dart';
import 'package:seek_player/core/storage/preferences_service.dart';
import 'package:seek_player/features/music_list/models/track.dart';
import 'package:seek_player/features/profile/statistics/models/daily_track_stat_entity.dart';
import 'package:seek_player/features/profile/statistics/models/period_stat_entity.dart';
import 'package:seek_player/features/profile/statistics/services/statistics_service.dart';

import 'helpers/test_database.dart';

DailyTrackStatEntity _stat(
  String day,
  String trackId,
  int playCount,
  int listenMs,
) {
  return DailyTrackStatEntity()
    ..day = day
    ..trackId = trackId
    ..title = 'T$trackId'
    ..playCount = playCount
    ..listenMs = listenMs;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late AppDatabase db;
  late ProviderContainer container;

  setUp(() async {
    db = openTestDatabase();
    SharedPreferences.setMockInitialValues({});
    container = ProviderContainer(
      overrides: [
        appDatabaseProvider.overrideWithValue(db),
        preferencesServiceProvider.overrideWithValue(
          await PreferencesService.create(),
        ),
      ],
    );
  });

  tearDown(() async {
    container.dispose();
    await db.close();
  });

  StatisticsController controller() =>
      container.read(statisticsControllerProvider.notifier);

  // 以下直接查資料庫,確認寫入確實落地(不是只改了記憶體內的 state)。
  Future<List<DailyTrackStatEntity>> details() =>
      db.select(db.dailyTrackStats).get();

  Future<List<PeriodStatEntity>> months() => db.select(db.periodStats).get();

  Future<PeriodStatEntity?> month(String period) => (db.select(
    db.periodStats,
  )..where((t) => t.period.equals(period))).getSingleOrNull();

  test('寫入後月總量與明細同交易成對累加（day 數據即明細，不另存）', () async {
    const track = Track(
      trackId: '1',
      uri: 'file:///a',
      filePath: '/a',
      title: 'A',
    );
    final c = controller();
    await c.recordPlay(track);
    await c.addListenTime(track, const Duration(seconds: 5));
    await c.recordPlay(
      const Track(trackId: '2', uri: 'file:///b', filePath: '/b', title: 'B'),
    );

    final period = StatisticsController.monthKey(DateTime.now());
    final monthTotal = (await month(period))!;
    expect(monthTotal.playCount, 2);
    expect(monthTotal.listenMs, 5000);

    // 與明細加總一致。
    final rows = await details();
    expect(rows, hasLength(2));
    expect(rows.fold(0, (s, d) => s + d.playCount), monthTotal.playCount);
    expect(rows.fold(0, (s, d) => s + d.listenMs), monthTotal.listenMs);

    // 記憶體內的 state 與資料庫一致。
    final state = container.read(statisticsControllerProvider);
    expect(state.totalPlayCount, 2);
    expect(state.totalListenMs, 5000);
    expect(c.monthlyTotals().single.playCount, 2);
  });

  test('沒等載入就連續寫入:不會漏記、也不會蓋掉資料庫既有的統計', () async {
    final today = StatisticsController.dayKey(DateTime.now());
    await db
        .into(db.dailyTrackStats)
        .insert(_stat(today, '1', 3, 300).toCompanion());

    const track = Track(trackId: '1', uri: 'u', filePath: '/a', title: 'A');
    final c = controller();
    // 不 await 個別呼叫:模擬播放時連續觸發。
    final pending = [
      c.recordPlay(track),
      c.addListenTime(track, const Duration(seconds: 5)),
    ];
    await Future.wait(pending);

    final row = (await details()).single;
    expect(row.playCount, 4);
    expect(row.listenMs, 5300);
  });

  test('v2 文件還原（無 monthlyTotals）：月總量由明細重建', () async {
    await controller().restoreFromRemote([
      _stat('2026-04-10', '1', 2, 100),
      _stat('2026-04-20', '1', 1, 40),
      _stat('2026-05-01', '1', 1, 30),
    ]);
    // 明細直接落地（day 數據就在這裡）。
    expect(await details(), hasLength(3));
    // 月總量由明細加總重建。
    expect((await month('2026-04'))!.playCount, 3);
    expect((await month('2026-04'))!.listenMs, 140);
    expect((await month('2026-05'))!.playCount, 1);
    // state 也換成還原後的資料。
    expect(container.read(statisticsControllerProvider).days, hasLength(3));
  });

  test('v3 文件還原：月粒度以雲端為準、明細直接落地', () async {
    // 雲端 month total 比明細加總大——模擬明細已被截斷、
    // 歷史總量只剩 monthlyTotals 保有的情境。
    await controller().restoreFromRemote(
      [_stat('2026-05-20', '1', 1, 30)],
      monthlyTotals: [
        PeriodStatEntity()
          ..period = '2026-05'
          ..playCount = 9
          ..listenMs = 999,
      ],
    );
    final detail = (await details()).single;
    expect(detail.day, '2026-05-20');
    expect(detail.trackId, '1');
    expect(detail.listenMs, 30);
    final total = (await month('2026-05'))!;
    expect(total.playCount, 9);
    expect(total.listenMs, 999);
  });

  test('還原時同一天同一曲重複的明細以後面那筆為準', () async {
    await controller().restoreFromRemote([
      _stat('2026-05-20', '1', 1, 30),
      _stat('2026-05-20', '1', 7, 70),
    ]);
    final detail = (await details()).single;
    expect(detail.playCount, 7);
    expect(detail.listenMs, 70);
  });

  test('還原整份覆寫：既有明細與月總量先被清空', () async {
    await controller().restoreFromRemote([_stat('2026-01-01', '9', 5, 500)]);
    await controller().restoreFromRemote([_stat('2026-02-02', '1', 1, 10)]);
    expect(await month('2026-01'), isNull);
    expect((await month('2026-02'))!.playCount, 1);
    expect(await details(), hasLength(1));
  });

  test('reset 同交易清空明細與月總量兩張表', () async {
    await controller().recordPlay(
      const Track(trackId: '1', uri: 'u', filePath: '/a', title: 'A'),
    );
    await controller().reset();
    expect(await details(), isEmpty);
    expect(await months(), isEmpty);
    expect(container.read(statisticsControllerProvider).days, isEmpty);
  });

  test('recomputePeriods 由明細重算指定日所屬月份', () async {
    final c = controller();
    await db.batch(
      (batch) => batch.insertAll(db.dailyTrackStats, [
        _stat('2026-06-01', '1', 3, 200).toCompanion(),
        _stat('2026-06-02', '1', 2, 100).toCompanion(),
        _stat('2026-05-30', '1', 4, 400).toCompanion(),
      ]),
    );
    await c.recomputePeriods(['2026-06-01']);
    // 6 月由整月明細重算（含未列在 dayKeys 的 06-02）。
    expect((await month('2026-06'))!.playCount, 5);
    expect((await month('2026-06'))!.listenMs, 300);
    // 未受影響的月份不重算。
    expect(await month('2026-05'), isNull);
  });
}
