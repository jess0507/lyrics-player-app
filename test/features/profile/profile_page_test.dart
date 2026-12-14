import 'package:flutter_test/flutter_test.dart';

import 'package:seek_player/features/profile/about/about_page.dart';
import 'package:seek_player/features/profile/account/account_page.dart';
import 'package:seek_player/features/profile/profile_page.dart';
import 'package:seek_player/features/profile/settings/settings_page.dart';
import 'package:seek_player/features/profile/statistics/models/daily_track_stat_entity.dart';
import 'package:seek_player/features/profile/statistics/statistics_page.dart';
import 'package:seek_player/features/profile/widgets/profile_entry.dart';
import 'package:seek_player/features/profile/widgets/profile_entry_tile.dart';
import 'package:seek_player/features/profile/widgets/profile_tile.dart';
import 'package:seek_player/shared/format.dart';
import 'package:seek_player/shared/widgets/dialog_action_button.dart';

import '../../helpers/fake_user.dart';
import '../../helpers/fixtures.dart';
import '../../helpers/test_app.dart';

/// 「更多」分頁:各入口列、右側的目前值、點了之後做什麼。
/// (意見回饋會開系統郵件 app,不在畫面測試的範圍。)
void main() {
  const location = '/profile';

  TestAppData data({
    List<DailyTrackStatEntity> stats = const [],
    bool firebaseAvailable = false,
    FakeUser? user,
  }) => TestAppData(
    tracks: sampleTracks,
    playlists: samplePlaylists(),
    stats: stats,
    firebaseAvailable: firebaseAvailable,
    user: user,
  );

  /// 標籤為 [label] 那一列右側顯示的值。
  String? valueOf(WidgetTester tester, String label) =>
      tester.widget<ProfileTile>(find.widgetWithText(ProfileTile, label)).value;

  group('顯示', () {
    testWidgets('依序列出帳戶、統計、設定、意見回饋、關於、重置', (tester) async {
      await pumpApp(tester, data(), location: location);

      expect(
        [
          for (final tile in tester.widgetList<ProfileEntryTile>(
            find.byType(ProfileEntryTile),
          ))
            tile.entry,
        ],
        [
          ProfileEntry.account,
          ProfileEntry.statistics,
          ProfileEntry.settings,
          ProfileEntry.feedback,
          ProfileEntry.about,
          ProfileEntry.reset,
        ],
      );
      for (final entry in ProfileEntry.values) {
        expect(find.text(entry.label(l10n)), findsOneWidget);
      }
    });

    testWidgets('關於列右側顯示版本號', (tester) async {
      await pumpApp(tester, data(), location: location);

      expect(valueOf(tester, l10n.profile_about), testAppVersion);
    });

    testWidgets('有統計時,統計列右側顯示總聆聽時長', (tester) async {
      await pumpApp(
        tester,
        data(
          stats: [
            dayStat('a', 'Alpha', plays: 2, seconds: 600),
            // 很久以前的也算進總時長。
            dayStat('b', 'Bravo', plays: 1, seconds: 60, daysAgo: 400),
          ],
        ),
        location: location,
      );

      expect(
        valueOf(tester, l10n.profile_statistics),
        formatDuration(const Duration(seconds: 660)),
      );
    });

    testWidgets('沒有統計時,統計列右側不顯示值', (tester) async {
      await pumpApp(tester, data(), location: location);

      expect(valueOf(tester, l10n.profile_statistics), isNull);
    });
  });

  group('帳戶狀態', () {
    testWidgets('Firebase 不可用:帳戶列沒有值,也沒有登出', (tester) async {
      await pumpApp(tester, data(), location: location);

      expect(valueOf(tester, l10n.profile_account), isNull);
      expect(find.text(l10n.account_sign_out), findsNothing);
    });

    testWidgets('未登入:帳戶列顯示登入,沒有登出', (tester) async {
      await pumpApp(tester, data(firebaseAvailable: true), location: location);

      expect(valueOf(tester, l10n.profile_account), l10n.account_sign_in);
      expect(find.text(l10n.account_sign_out), findsNothing);
    });

    testWidgets('已登入:帳戶列顯示名稱,底部有登出', (tester) async {
      await pumpApp(
        tester,
        data(
          firebaseAvailable: true,
          user: FakeUser(displayName: 'Jess', email: 'jess@example.com'),
        ),
        location: location,
      );

      expect(valueOf(tester, l10n.profile_account), 'Jess');
      expect(find.text(l10n.account_sign_out), findsOneWidget);
    });

    testWidgets('已登入但沒有名稱:改顯示 email', (tester) async {
      await pumpApp(
        tester,
        data(
          firebaseAvailable: true,
          user: FakeUser(displayName: '', email: 'jess@example.com'),
        ),
        location: location,
      );

      expect(valueOf(tester, l10n.profile_account), 'jess@example.com');
    });

    testWidgets('匿名帳號:帳戶列顯示匿名', (tester) async {
      await pumpApp(
        tester,
        data(firebaseAvailable: true, user: FakeUser(isAnonymous: true)),
        location: location,
      );

      expect(valueOf(tester, l10n.profile_account), l10n.account_anonymous);
    });
  });

  group('導頁', () {
    testWidgets('點設定進設定頁', (tester) async {
      final app = await pumpApp(tester, data(), location: location);

      await tapAndSettle(tester, find.text(l10n.profile_settings));

      expect(find.byType(SettingsPage), findsOneWidget);
      expect(app.location, '/profile/settings');
    });

    testWidgets('點統計進統計頁', (tester) async {
      final app = await pumpApp(tester, data(), location: location);

      await tapAndSettle(tester, find.text(l10n.profile_statistics));

      expect(find.byType(StatisticsPage), findsOneWidget);
      expect(app.location, '/profile/statistics');
    });

    testWidgets('點關於進關於頁', (tester) async {
      final app = await pumpApp(tester, data(), location: location);

      await tapAndSettle(tester, find.text(l10n.profile_about));

      expect(find.byType(AboutPage), findsOneWidget);
      expect(app.location, '/profile/about');
    });

    testWidgets('點帳戶進帳戶頁;Firebase 不可用時顯示功能停用', (tester) async {
      await pumpApp(tester, data(), location: location);

      await tapAndSettle(tester, find.text(l10n.profile_account));

      expect(find.byType(AccountPage), findsOneWidget);
      expect(find.text(l10n.account_unavailable), findsOneWidget);
    });
  });

  group('重置', () {
    testWidgets('點重置跳出確認對話框', (tester) async {
      final app = await pumpApp(tester, data(), location: location);

      await tapAndSettle(tester, find.text(l10n.profile_reset));

      expect(inDialog(find.text(l10n.profile_reset_title)), findsOneWidget);
      expect(inDialog(find.text(l10n.profile_reset_message)), findsOneWidget);
      expect(app.appDataReset.resetCount, 0);
    });

    testWidgets('按取消:不重置', (tester) async {
      final app = await pumpApp(tester, data(), location: location);

      await tapAndSettle(tester, find.text(l10n.profile_reset));
      await tapAndSettle(
        tester,
        find.widgetWithText(DialogActionButton, l10n.common_cancel),
      );

      expect(app.appDataReset.resetCount, 0);
      expect(find.byType(ProfilePage), findsOneWidget);
    });

    testWidgets('按確認:清空 app 資料', (tester) async {
      final app = await pumpApp(tester, data(), location: location);

      await tapAndSettle(tester, find.text(l10n.profile_reset));
      await tapAndSettle(
        tester,
        find.widgetWithText(DialogActionButton, l10n.common_confirm),
      );

      expect(app.appDataReset.resetCount, 1);
    });
  });
}
