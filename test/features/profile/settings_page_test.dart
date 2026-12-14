import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:seek_player/features/profile/settings/language_page.dart';
import 'package:seek_player/shared/l10n_lookup.dart';
import 'package:seek_player/shared/models/player_default_tab.dart';
import 'package:seek_player/shared/providers/settings_controller.dart';
import 'package:seek_player/shared/theme/app_theme.dart';

import '../../helpers/test_app.dart';

/// 「更多 › 設定」:顯示目前的設定;改了之後 state 與偏好設定跟著變。
void main() {
  const location = '/profile/settings';

  Future<TestApp> openSettings(
    WidgetTester tester, {
    Map<String, Object> prefs = const {},
  }) => pumpApp(tester, TestAppData(prefs: prefs), location: location);

  SettingsState settings(TestApp app) =>
      app.container.read(settingsControllerProvider);

  /// 先捲到看得見再點(設定頁比畫面長)。
  Future<void> scrollAndTap(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.pumpAndSettle();
    await tapAndSettle(tester, finder);
  }

  /// 主題色的色塊,依 [AppColorSeed.values] 的順序。
  Finder swatches() => find.descendant(
    of: find.byType(Wrap),
    matching: find.byWidgetPredicate(
      (widget) =>
          widget is Semantics &&
          widget.properties.button == true &&
          widget.properties.selected != null,
    ),
  );

  /// 目前選中的色塊是第幾個。
  int selectedSwatch(WidgetTester tester) => tester
      .widgetList<Semantics>(swatches())
      .toList()
      .indexWhere((s) => s.properties.selected == true);

  SwitchListTile switchTile(WidgetTester tester, String title) =>
      tester.widget<SwitchListTile>(find.widgetWithText(SwitchListTile, title));

  group('預設值', () {
    testWidgets('語言跟隨系統、主題跟隨系統、預設主題色、漸層開啟、播放頁預設封面', (tester) async {
      final app = await openSettings(tester);

      expect(
        find.widgetWithText(AppBar, l10n.profile_settings),
        findsOneWidget,
      );
      expect(
        find.widgetWithText(ListTile, l10n.settings_language_system),
        findsOneWidget,
      );
      final state = settings(app);
      expect(state.locale, isNull);
      expect(state.themeMode, ThemeMode.system);
      expect(state.seedColor, AppColorSeed.defaultSeed);
      expect(state.playerDefaultTab, PlayerDefaultTab.artwork);
      expect(switchTile(tester, l10n.settings_gradient).value, isTrue);
      expect(switchTile(tester, l10n.settings_gradient_cover).value, isTrue);
    });

    testWidgets('偏好設定已有紀錄時,照紀錄顯示', (tester) async {
      final app = await openSettings(
        tester,
        prefs: {
          localePrefKey: 'zh_TW',
          themeModePrefKey: 'dark',
          seedColorPrefKey: AppColorSeed.purple.name,
          useGradientPrefKey: false,
          playerDefaultTabPrefKey: PlayerDefaultTab.fullScreenLyrics.name,
        },
      );

      // 語言列顯示該語言自己的名稱。
      expect(find.widgetWithText(ListTile, '繁體中文'), findsOneWidget);
      final state = settings(app);
      expect(state.themeMode, ThemeMode.dark);
      expect(state.playerDefaultTab, PlayerDefaultTab.fullScreenLyrics);
      expect(selectedSwatch(tester), AppColorSeed.purple.index);
      // 語言設成繁體中文,畫面上的文字也是繁體中文。
      final zh = lookupL10n(const Locale('zh', 'TW'));
      expect(switchTile(tester, zh.settings_gradient).value, isFalse);
    });
  });

  group('主題', () {
    testWidgets('選深色:state 與偏好設定都換成深色', (tester) async {
      final app = await openSettings(tester);

      await scrollAndTap(tester, find.text(l10n.settings_theme_dark));

      expect(settings(app).themeMode, ThemeMode.dark);
      expect(app.prefs.getString(themeModePrefKey), 'dark');
      // 主題列的副標題跟著換(加上選項本身,共兩處)。
      expect(find.text(l10n.settings_theme_dark), findsNWidgets(2));
    });

    testWidgets('選淺色', (tester) async {
      final app = await openSettings(tester);

      await scrollAndTap(tester, find.text(l10n.settings_theme_light));

      expect(settings(app).themeMode, ThemeMode.light);
      expect(app.prefs.getString(themeModePrefKey), 'light');
    });
  });

  group('主題色', () {
    testWidgets('每個主題色一個色塊,預設選中預設色', (tester) async {
      await openSettings(tester);

      expect(swatches(), findsNWidgets(AppColorSeed.values.length));
      expect(selectedSwatch(tester), AppColorSeed.defaultSeed.index);
    });

    testWidgets('點色塊:換成該主題色並記進偏好設定', (tester) async {
      final app = await openSettings(tester);

      await scrollAndTap(tester, swatches().at(AppColorSeed.blue.index));

      expect(settings(app).seedColor, AppColorSeed.blue);
      expect(app.prefs.getString(seedColorPrefKey), AppColorSeed.blue.name);
      expect(selectedSwatch(tester), AppColorSeed.blue.index);
    });
  });

  group('漸層', () {
    testWidgets('關掉漸層:記進偏好設定,「依封面取色」跟著停用', (tester) async {
      final app = await openSettings(tester);
      expect(
        switchTile(tester, l10n.settings_gradient_cover).onChanged,
        isNotNull,
      );

      await scrollAndTap(tester, find.text(l10n.settings_gradient));

      expect(settings(app).useGradient, isFalse);
      expect(app.prefs.getBool(useGradientPrefKey), isFalse);
      expect(
        switchTile(tester, l10n.settings_gradient_cover).onChanged,
        isNull,
      );
    });

    testWidgets('關掉依封面取色:記進偏好設定,漸層仍開著', (tester) async {
      final app = await openSettings(tester);

      await scrollAndTap(tester, find.text(l10n.settings_gradient_cover));

      expect(settings(app).gradientFromCover, isFalse);
      expect(app.prefs.getBool(gradientFromCoverPrefKey), isFalse);
      expect(settings(app).useGradient, isTrue);
    });
  });

  group('播放頁預設分頁', () {
    testWidgets('選滿版歌詞:state 與偏好設定跟著變', (tester) async {
      final app = await openSettings(tester);

      await scrollAndTap(
        tester,
        find.text(l10n.settings_player_tab_full_screen_lyrics),
      );

      expect(settings(app).playerDefaultTab, PlayerDefaultTab.fullScreenLyrics);
      expect(
        app.prefs.getString(playerDefaultTabPrefKey),
        PlayerDefaultTab.fullScreenLyrics.name,
      );
    });

    testWidgets('選內嵌歌詞', (tester) async {
      final app = await openSettings(tester);

      await scrollAndTap(
        tester,
        find.text(l10n.settings_player_tab_embedded_lyrics),
      );

      expect(settings(app).playerDefaultTab, PlayerDefaultTab.embeddedLyrics);
    });
  });

  testWidgets('點語言列進語言頁', (tester) async {
    final app = await openSettings(tester);

    await tapAndSettle(tester, find.text(l10n.settings_language));

    expect(find.byType(LanguagePage), findsOneWidget);
    expect(app.location, '/profile/settings/language');
  });
}
