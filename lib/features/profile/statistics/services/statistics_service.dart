import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:seek_player/core/backup/backup_state_store.dart';
import 'package:seek_player/core/storage/app_database.dart';
import 'package:seek_player/core/storage/app_database_provider.dart';
import 'package:seek_player/core/storage/entity_companions.dart';
import 'package:seek_player/features/music_list/models/track.dart';
import 'package:seek_player/features/profile/statistics/models/daily_track_stat_entity.dart';
import 'package:seek_player/features/profile/statistics/models/period_stat_entity.dart';

/// 聆聽統計：由資料庫的每日 × 每首歌記錄導出的 view。
///
/// 不存任何總和——累計總量、排行、每日總量皆於讀取時由 [days] 聚合導出，
/// 本機與雲端結構對稱，不會有「總計與明細對不上」的問題。
class StatisticsData {
  const StatisticsData(this.days, [this.months = const []]);

  /// 每日 × 每首歌的記錄（依日期升冪）。
  final List<DailyTrackStatEntity> days;

  /// 月粒度 totals（依 period 升冪），與 [days] 同交易維護。只有整份統計
  /// （[statisticsControllerProvider] 的 state）帶這份資料；[onDay] 等導出
  /// 的子集為空。
  final List<PeriodStatEntity> months;

  int get totalPlayCount => days.fold(0, (sum, d) => sum + d.playCount);

  int get totalListenMs => days.fold(0, (sum, d) => sum + d.listenMs);

  Duration get totalListenTime => Duration(milliseconds: totalListenMs);

  /// 某一天（本地日期）的統計子集：導出 getter 全部只算該日。
  StatisticsData onDay(DateTime date) =>
      _matching(StatisticsController.dayKey(date));

  /// 某一月的統計子集。
  StatisticsData inMonth(DateTime date) =>
      _matching('${StatisticsController.monthKey(date)}-');

  /// 某一年的統計子集。
  StatisticsData inYear(DateTime date) =>
      _matching('${StatisticsController.yearKey(date)}-');

  /// 期間內聽過的所有歌與各自的次數、時長（title 聚合，依聆聽時長排序）。
  ///
  /// 以 title 聚合：從雲端還原的記錄帶舊裝置的 trackId，同一首歌在新裝置
  /// 播放會另起一筆，聚合後才不會同曲分裂成兩列。
  List<TrackRanking> allTracks() => _aggregateByTitle(days);

  /// 依聆聽時長排序的前幾名（跨日加總；標題、次數、聆聽時長）。
  List<TrackRanking> topTracks([int limit = 5]) =>
      allTracks().take(limit).toList();

  /// 每日總量（依日期升冪），供時間軸圖表使用；
  /// 缺日（沒聽歌的天）不產生條目，由顯示層補零。
  List<DailyTotal> dailyTotals() {
    final byDay = <String, ({int playCount, int listenMs})>{};
    for (final d in days) {
      final prev = byDay[d.day] ?? (playCount: 0, listenMs: 0);
      byDay[d.day] = (
        playCount: prev.playCount + d.playCount,
        listenMs: prev.listenMs + d.listenMs,
      );
    }
    final keys = byDay.keys.toList()..sort();
    return [
      for (final day in keys)
        DailyTotal(
          day: day,
          playCount: byDay[day]!.playCount,
          listenTime: Duration(milliseconds: byDay[day]!.listenMs),
        ),
    ];
  }

  /// day key 為定長 `yyyy-MM-dd`，prefix 比對即可取日（完整 key）／月／年。
  StatisticsData _matching(String prefix) => StatisticsData([
    for (final d in days)
      if (d.day.startsWith(prefix)) d,
  ]);

  static List<TrackRanking> _aggregateByTitle(
    Iterable<DailyTrackStatEntity> records,
  ) {
    final byTitle = <String, ({int playCount, int listenMs})>{};
    for (final r in records) {
      final prev = byTitle[r.title] ?? (playCount: 0, listenMs: 0);
      byTitle[r.title] = (
        playCount: prev.playCount + r.playCount,
        listenMs: prev.listenMs + r.listenMs,
      );
    }
    return [
      for (final e in byTitle.entries)
        TrackRanking(
          title: e.key,
          playCount: e.value.playCount,
          listenTime: Duration(milliseconds: e.value.listenMs),
        ),
    ]..sort((a, b) => b.listenTime.compareTo(a.listenTime));
  }
}

/// 排行榜單一列：同 title 聚合後的次數與聆聽時長。
class TrackRanking {
  const TrackRanking({
    required this.title,
    required this.playCount,
    required this.listenTime,
  });

  final String title;
  final int playCount;
  final Duration listenTime;
}

/// 單日聚合總量（時間軸圖表的一個資料點）。
class DailyTotal {
  const DailyTotal({
    required this.day,
    required this.playCount,
    required this.listenTime,
  });

  /// 本地日期 `yyyy-MM-dd`。
  final String day;
  final int playCount;
  final Duration listenTime;
}

/// 統計的讀寫。整份統計載入後留在記憶體([state]),查詢都由 state 導出;
/// 寫入先更新 state,再把變動的列寫回資料庫。
///
/// 資料庫是非同步的:provider 建立時 state 先是空的,載入完成後才換成實際
/// 資料。需要完整資料的呼叫端(雲端同步 / 備份)先 `await` [ensureLoaded];
/// 本類別的寫入方法都會自己等載入完成。
class StatisticsController extends Notifier<StatisticsData> {
  AppDatabase get _db => ref.read(appDatabaseProvider);
  $DailyTrackStatsTable get _days => _db.dailyTrackStats;
  $PeriodStatsTable get _periods => _db.periodStats;

  late Future<void> _loaded;

  @override
  StatisticsData build() {
    _loaded = _load();
    return const StatisticsData([]);
  }

  /// 等資料庫內的統計載入 state。
  Future<void> ensureLoaded() => _loaded;

  Future<void> _load() async {
    final days =
        await (_db.select(_days)..orderBy([
              (t) => OrderingTerm.asc(t.day),
              (t) => OrderingTerm.asc(t.id),
            ]))
            .get();
    final months = await (_db.select(
      _periods,
    )..orderBy([(t) => OrderingTerm.asc(t.period)])).get();
    state = StatisticsData(days, months);
  }

  /// 一首曲目開始播放時呼叫。
  Future<void> recordPlay(Track track) => _record(track, playCount: 1);

  /// 累加該曲目當日的聆聽時長（播放期間定期取樣）。
  Future<void> addListenTime(Track track, Duration duration) async {
    if (duration <= Duration.zero) return;
    await _record(track, listenMs: duration.inMilliseconds);
  }

  /// 累加兩筆：每曲明細（今天, trackId）與本月 month total，寫回時在同一個
  /// 交易內——明細與月總量必成對，不會出現只寫一半的狀態。
  /// day total 不另存：day 數據就是明細本身，週/月視圖直接由明細聚合。
  ///
  /// 只把這一筆增量套進 state，不全量重讀（addListenTime 每 5 秒取樣一次）。
  Future<void> _record(
    Track track, {
    int playCount = 0,
    int listenMs = 0,
  }) async {
    await _loaded;
    final now = DateTime.now();
    final today = dayKey(now);

    final days = [...state.days];
    // 今天的記錄在升冪清單尾端，從後面找。
    final i = days.lastIndexWhere(
      (d) => d.day == today && d.trackId == track.trackId,
    );
    final day = DailyTrackStatEntity()
      ..day = today
      ..trackId = track.trackId
      ..title = track.title
      ..playCount = (i >= 0 ? days[i].playCount : 0) + playCount
      ..listenMs = (i >= 0 ? days[i].listenMs : 0) + listenMs;
    if (i >= 0) {
      days[i] = day;
    } else {
      days.add(day); // 新記錄必為今天，接在升冪清單尾端即仍有序
    }

    final period = monthKey(now);
    final months = [...state.months];
    final j = months.indexWhere((m) => m.period == period);
    final month = PeriodStatEntity()
      ..period = period
      ..playCount = (j >= 0 ? months[j].playCount : 0) + playCount
      ..listenMs = (j >= 0 ? months[j].listenMs : 0) + listenMs;
    if (j >= 0) {
      months[j] = month;
    } else {
      months
        ..add(month)
        ..sort((a, b) => a.period.compareTo(b.period));
    }

    state = StatisticsData(days, months);
    ref.read(backupStateStoreProvider).markStatsModified();
    await _db.transaction(() async {
      await _putDay(day);
      await _putMonth(month);
    });
  }

  /// 以 (day, trackId) upsert 一筆明細。
  Future<void> _putDay(DailyTrackStatEntity day) {
    final row = day.toCompanion().copyWith(id: const Value.absent());
    return _db
        .into(_days)
        .insert(
          row,
          onConflict: DoUpdate((_) => row, target: [_days.day, _days.trackId]),
        );
  }

  /// 以 period upsert 一筆月總量。
  Future<void> _putMonth(PeriodStatEntity month) {
    final row = month.toCompanion().copyWith(id: const Value.absent());
    return _db
        .into(_periods)
        .insert(
          row,
          onConflict: DoUpdate((_) => row, target: [_periods.period]),
        );
  }

  /// 月粒度 totals（依 period 升冪），供備份上傳（`statistics.json` 每月的
  /// playCount / listenMs，見 StatisticsBackup）。呼叫前先 [ensureLoaded]。
  List<PeriodStatEntity> monthlyTotals() => state.months;

  /// 定向重算：只重算指定日所屬的 month bucket（讀資料庫內該月的明細聚合後
  /// 覆寫，沒有明細的月份歸零），完成後重新載入 state。
  /// 用於「已知哪幾天的明細被批次改動」的場合。
  Future<void> recomputePeriods(Iterable<String> dayKeys) async {
    await _loaded;
    final periods = {for (final d in dayKeys) d.substring(0, 7)};
    await _db.transaction(() async {
      for (final period in periods) {
        final records = await (_db.select(
          _days,
        )..where((t) => t.day.like('$period-%'))).get();
        await _putMonth(
          _aggregateMonthTotals(records).firstOrNull ??
              (PeriodStatEntity()..period = period),
        );
      }
    });
    await _load();
  }

  /// 清空本機統計（明細與期間 totals 同交易清空）。
  /// 雲端備份的刪除由呼叫端透過 GoogleDriveBackupService 處理。
  Future<void> reset() async {
    await _loaded;
    state = const StatisticsData([]);
    ref.read(backupStateStoreProvider).markStatsModified();
    await _db.transaction(() async {
      await _db.delete(_days).go();
      await _db.delete(_periods).go();
    });
  }

  /// 還原雲端備份（整份覆寫本機）。
  ///
  /// [monthlyTotals] 為雲端備份檔內的月粒度 totals——月粒度以雲端為準
  /// （將來明細被截斷後，月總量只有雲端是完整的）；未提供時（例：本機
  /// 測試、備份檔缺月總量）由明細單趟重建月總量。
  /// day 數據即明細本身，隨 [entities] 一併落地，兩種情形都不需另外重建。
  ///
  /// 還原不算本機變更：不更新 lastModifiedAt，避免還原後馬上又觸發上傳。
  Future<void> restoreFromRemote(
    List<DailyTrackStatEntity> entities, {
    List<PeriodStatEntity>? monthlyTotals,
  }) async {
    await _loaded;
    // 一天一曲一筆、一個月一筆（唯一索引），重複的以後面那筆為準。
    final days = {for (final e in entities) (e.day, e.trackId): e}.values;
    final months = {
      for (final m in monthlyTotals ?? _aggregateMonthTotals(days)) m.period: m,
    }.values;
    await _db.transaction(() async {
      await _db.delete(_days).go();
      await _db.delete(_periods).go();
      await _db.batch((batch) {
        // id 是本機列號，不沿用外來的。
        batch
          ..insertAll(_days, [
            for (final d in days)
              d.toCompanion().copyWith(id: const Value.absent()),
          ])
          ..insertAll(_periods, [
            for (final m in months)
              m.toCompanion().copyWith(id: const Value.absent()),
          ]);
      });
    });
    await _load();
  }

  /// 由明細在記憶體單趟聚合出月粒度 totals（v2 還原重建用）。
  static List<PeriodStatEntity> _aggregateMonthTotals(
    Iterable<DailyTrackStatEntity> records,
  ) {
    final byMonth = <String, ({int playCount, int listenMs})>{};
    for (final r in records) {
      final month = r.day.substring(0, 7);
      final prev = byMonth[month] ?? (playCount: 0, listenMs: 0);
      byMonth[month] = (
        playCount: prev.playCount + r.playCount,
        listenMs: prev.listenMs + r.listenMs,
      );
    }
    return [
      for (final e in byMonth.entries)
        PeriodStatEntity()
          ..period = e.key
          ..playCount = e.value.playCount
          ..listenMs = e.value.listenMs,
    ];
  }

  /// 本地日期轉 `yyyy-MM-dd` key。
  static String dayKey(DateTime t) => '${monthKey(t)}-${_pad(t.day)}';

  /// 本地日期轉 `yyyy-MM` key。
  static String monthKey(DateTime t) => '${yearKey(t)}-${_pad(t.month)}';

  /// 本地日期轉 `yyyy` key。
  static String yearKey(DateTime t) => t.year.toString().padLeft(4, '0');

  static String _pad(int n) => n.toString().padLeft(2, '0');
}

final statisticsControllerProvider =
    NotifierProvider<StatisticsController, StatisticsData>(
      StatisticsController.new,
    );
