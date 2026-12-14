import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:seek_player/shared/app_locales.dart';
import 'package:seek_player/shared/l10n_lookup.dart';
import 'package:seek_player/shared/providers/settings_controller.dart';

import '../../helpers/test_app.dart';

/// 「更多 › 設定 › 語言」:列出可選的語言,選了之後畫面換語系。
void main() {
  const location = '/profile/settings/language';
  const traditionalChinese = Locale('zh', 'TW');

  Future<TestApp> openLanguages(
    WidgetTester tester, {
    Map<String, Object> prefs = const {},
  }) => pumpApp(tester, TestAppData(prefs: prefs), location: location);

  Locale? currentLocale(TestApp app) =>
      app.container.read(settingsControllerProvider).locale;

  /// 目前選中的選項(null 為跟隨系統)。
  Locale? selected(WidgetTester tester) => tester
      .widget<RadioGroup<Locale?>>(find.byType(RadioGroup<Locale?>))
      .groupValue;

  /// 先捲到看得見再點(語言多,清單比畫面長)。
  Future<void> choose(WidgetTester tester, String label) async {
    final option = find.widgetWithText(RadioListTile<Locale?>, label);
    await tester.scrollUntilVisible(option, 200);
    await tapAndSettle(tester, option);
  }

  testWidgets('第一項是跟隨系統,其後依序列出各語言自己的名稱', (tester) async {
    await openLanguages(tester);

    expect(find.widgetWithText(AppBar, l10n.settings_language), findsOneWidget);
    final first = tester.widget<RadioListTile<Locale?>>(
      find.byType(RadioListTile<Locale?>).first,
    );
    expect(first.value, isNull);
    expect(find.text(l10n.settings_language_system), findsOneWidget);
    for (final option in kAppLocales.take(3)) {
      expect(find.text(option.nativeName), findsOneWidget);
    }
  });

  testWidgets('預設選中跟隨系統', (tester) async {
    final app = await openLanguages(tester);

    expect(selected(tester), isNull);
    expect(currentLocale(app), isNull);
  });

  testWidgets('選繁體中文:記進偏好設定,畫面文字換成繁體中文', (tester) async {
    final app = await openLanguages(tester);

    await choose(tester, '繁體中文');

    expect(currentLocale(app), traditionalChinese);
    expect(app.prefs.getString(localePrefKey), 'zh_TW');
    expect(selected(tester), traditionalChinese);
    expect(
      find.widgetWithText(
        AppBar,
        lookupL10n(traditionalChinese).settings_language,
      ),
      findsOneWidget,
    );
  });

  testWidgets('偏好設定已有語言時,開啟就選中它並用該語言顯示', (tester) async {
    await openLanguages(tester, prefs: {localePrefKey: 'zh_TW'});

    expect(selected(tester), traditionalChinese);
    expect(
      find.widgetWithText(
        AppBar,
        lookupL10n(traditionalChinese).settings_language,
      ),
      findsOneWidget,
    );
  });

  testWidgets('改回跟隨系統:清掉偏好設定', (tester) async {
    final app = await openLanguages(tester, prefs: {localePrefKey: 'zh_TW'});

    await choose(
      tester,
      lookupL10n(traditionalChinese).settings_language_system,
    );

    expect(currentLocale(app), isNull);
    expect(app.prefs.getString(localePrefKey), isNull);
    expect(find.widgetWithText(AppBar, l10n.settings_language), findsOneWidget);
  });
}
