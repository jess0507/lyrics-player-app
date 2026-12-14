import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:seek_player/features/profile/statistics/models/daily_track_stat_entity.dart';
import 'package:seek_player/features/profile/statistics/widgets/listen_time_chart.dart';
import 'package:seek_player/shared/format.dart';
import 'package:seek_player/shared/widgets/dialog_action_button.dart';

import '../../helpers/fake_user.dart';
import '../../helpers/fixtures.dart';
import '../../helpers/test_app.dart';

/// 「更多 › 統計」:總時長、播放次數、最常播放排行,以及重設。
void main() {
  const location = '/profile/statistics';

  /// 最近 7 天:Alpha 今天 2 次 600 秒、昨天 1 次 300 秒;Bravo 今天 1 次 60 秒。
  /// 10 天前:Charlie 5 次 1000 秒(只有月視圖看得到)。
  List<DailyTrackStatEntity> sampleStats() => [
    dayStat('a', 'Alpha', plays: 2, seconds: 600),
    dayStat('b', 'Bravo', plays: 1, seconds: 60),
    dayStat('a', 'Alpha', plays: 1, seconds: 300, daysAgo: 1),
    dayStat('c', 'Charlie', plays: 5, seconds: 1000, daysAgo: 10),
  ];

  TestAppData data({
    List<DailyTrackStatEntity>? stats,
    bool firebaseAvailable = false,
    FakeUser? user,
  }) => TestAppData(
    stats: stats ?? sampleStats(),
    firebaseAvailable: firebaseAvailable,
    user: user,
  );

  String time(int seconds) => formatDuration(Duration(seconds: seconds));

  /// 排行各列的「曲名 / 聆聽時長 / 次數」,由上到下。
  List<(String, String, String)> ranking(WidgetTester tester) => [
    for (final tile in tester.widgetList<ListTile>(find.byType(ListTile)))
      (
        (tile.title! as Text).data!,
        (tile.subtitle! as Text).data!,
        (tile.trailing! as Text).data!,
      ),
  ];

  Finder resetButton() => iconButtonWithTooltip(l10n.statistics_reset);

  group('沒有資料', () {
    testWidgets('顯示空狀態,沒有重設按鈕', (tester) async {
      await pumpApp(tester, data(stats: const []), location: location);

      expect(
        find.widgetWithText(AppBar, l10n.profile_statistics),
        findsOneWidget,
      );
      expect(find.text(l10n.statistics_empty), findsOneWidget);
      expect(resetButton(), findsNothing);
      expect(find.byType(ListenTimeChart), findsNothing);
    });
  });

  group('有資料(預設看最近 7 天)', () {
    testWidgets('兩張卡片顯示這段期間的總聆聽時長與播放次數', (tester) async {
      await pumpApp(tester, data(), location: location);

      expect(find.text(l10n.statistics_total_time), findsOneWidget);
      expect(find.text(l10n.statistics_play_count), findsOneWidget);
      // 600 + 60 + 300 秒;2 + 1 + 1 次(10 天前的不算)。
      expect(find.text(time(960)), findsOneWidget);
      expect(find.text('4'), findsOneWidget);
    });

    testWidgets('最常播放:同一首歌跨日加總,依聆聽時長排', (tester) async {
      await pumpApp(tester, data(), location: location);

      expect(find.text(l10n.statistics_top_tracks), findsOneWidget);
      expect(ranking(tester), [
        ('Alpha', time(900), '×3'),
        ('Bravo', time(60), '×1'),
      ]);
    });

    testWidgets('排行最多列五名', (tester) async {
      await pumpApp(
        tester,
        data(
          stats: [
            for (var i = 1; i <= 7; i++)
              dayStat('t$i', 'Track $i', plays: 1, seconds: i * 10),
          ],
        ),
        location: location,
      );

      expect(
        [for (final row in ranking(tester)) row.$1],
        ['Track 7', 'Track 6', 'Track 5', 'Track 4', 'Track 3'],
      );
    });

    testWidgets('下方有聆聽時間圖表,可切週 / 月 / 年', (tester) async {
      await pumpApp(tester, data(), location: location);

      expect(find.byType(ListenTimeChart), findsOneWidget);
      expect(find.text(l10n.statistics_chart_week), findsOneWidget);
      expect(find.text(l10n.statistics_chart_month), findsOneWidget);
      expect(find.text(l10n.statistics_chart_year), findsOneWidget);
    });

    testWidgets('切到月:卡片與排行改看最近 30 天', (tester) async {
      await pumpApp(tester, data(), location: location);

      final month = find.text(l10n.statistics_chart_month);
      await tester.ensureVisible(month);
      await tester.pumpAndSettle();
      await tapAndSettle(tester, month);

      expect(find.text(time(1960)), findsOneWidget);
      expect(find.text('9'), findsOneWidget);
      expect(ranking(tester), [
        ('Charlie', time(1000), '×5'),
        ('Alpha', time(900), '×3'),
        ('Bravo', time(60), '×1'),
      ]);
    });
  });

  group('重設', () {
    testWidgets('未登入:確認對話框說明會刪除本機的統計', (tester) async {
      await pumpApp(tester, data(), location: location);

      await tapAndSettle(tester, resetButton());

      expect(inDialog(find.text(l10n.statistics_reset_title)), findsOneWidget);
      expect(
        inDialog(find.text(l10n.statistics_reset_message)),
        findsOneWidget,
      );
    });

    testWidgets('已登入:確認對話框提醒雲端備份也會刪除', (tester) async {
      await pumpApp(
        tester,
        data(firebaseAvailable: true, user: FakeUser()),
        location: location,
      );

      await tapAndSettle(tester, resetButton());

      expect(
        inDialog(find.text(l10n.statistics_reset_message_cloud)),
        findsOneWidget,
      );
    });

    testWidgets('按確認:清空統計、回到空狀態,並上傳歸零後的備份', (tester) async {
      final app = await pumpApp(tester, data(), location: location);

      await tapAndSettle(tester, resetButton());
      await tapAndSettle(
        tester,
        find.widgetWithText(DialogActionButton, l10n.statistics_reset_confirm),
      );

      expect(app.statistics.resetCount, 1);
      expect(app.sync.uploadAfterResetCount, 1);
      expect(find.text(l10n.statistics_empty), findsOneWidget);
      expect(resetButton(), findsNothing);
    });

    testWidgets('按取消:統計還在', (tester) async {
      final app = await pumpApp(tester, data(), location: location);

      await tapAndSettle(tester, resetButton());
      await tapAndSettle(
        tester,
        find.widgetWithText(DialogActionButton, l10n.common_cancel),
      );

      expect(app.statistics.resetCount, 0);
      expect(app.sync.uploadAfterResetCount, 0);
      expect(find.text(time(960)), findsOneWidget);
    });
  });
}
