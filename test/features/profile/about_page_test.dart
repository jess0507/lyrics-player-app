import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/test_app.dart';

/// 「更多 › 關於」:app 名稱、版本號與各連結列。
/// (隱私權政策會開外部瀏覽器、開放原始碼授權是 Flutter 內建頁,不在這裡測。)
void main() {
  const location = '/profile/about';

  testWidgets('顯示 app 名稱與各列', (tester) async {
    await pumpApp(tester, const TestAppData(), location: location);

    expect(find.widgetWithText(AppBar, l10n.profile_about), findsOneWidget);
    expect(find.text(l10n.app_title), findsOneWidget);
    expect(find.widgetWithText(ListTile, l10n.about_version), findsOneWidget);
    expect(find.widgetWithText(ListTile, l10n.about_privacy), findsOneWidget);
    expect(find.widgetWithText(ListTile, l10n.about_licenses), findsOneWidget);
  });

  testWidgets('版本列右側顯示版本號', (tester) async {
    await pumpApp(tester, const TestAppData(), location: location);

    final version = tester.widget<ListTile>(
      find.widgetWithText(ListTile, l10n.about_version),
    );
    expect((version.trailing! as Text).data, testAppVersion);
  });

  testWidgets('有套用熱更新時,版本號帶 patch 編號', (tester) async {
    await pumpApp(
      tester,
      const TestAppData(appVersion: 'v1.2.3 (45) patch 2'),
      location: location,
    );

    expect(find.text('v1.2.3 (45) patch 2'), findsOneWidget);
  });
}
