import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:integration_test/integration_test.dart';

import 'package:seek_player/app.dart';
import 'package:seek_player/core/audio/audio_player_service.dart';
import 'package:seek_player/core/auth/auth_service.dart';
import 'package:seek_player/features/library/library_page.dart';
import 'package:seek_player/features/library/models/library_section.dart';
import 'package:seek_player/features/library/providers/library_section_controller.dart';
import 'package:seek_player/features/library/providers/local_music_tracks_provider.dart';
import 'package:seek_player/features/mini_player/mini_player.dart';
import 'package:seek_player/features/mini_player/widgets/mini_play_pause_button.dart';
import 'package:seek_player/features/music_list/models/track.dart';
import 'package:seek_player/features/player/player_page.dart';
import 'package:seek_player/features/player/providers/current_media_item_provider.dart';
import 'package:seek_player/features/player/widgets/player_controls.dart';
import 'package:seek_player/features/player/widgets/seek_bar.dart';
import 'package:seek_player/features/profile/account/widgets/sign_in_button.dart';
import 'package:seek_player/features/profile/account/widgets/try_to_sign_in_view.dart';
import 'package:seek_player/features/profile/account/widgets/user_info_view.dart';
import 'package:seek_player/features/profile/profile_page.dart';
import 'package:seek_player/features/profile/widgets/profile_tile.dart';
import 'package:seek_player/features/profile/widgets/sign_out_card.dart';
import 'package:seek_player/l10n/app_localizations.dart';
import 'package:seek_player/main.dart' as app;
import 'package:seek_player/router/app_router.dart';
import 'package:seek_player/shared/widgets/marquee_text.dart';
import 'package:seek_player/shared/widgets/track_list_tile.dart';

import 'helpers/pump_until.dart';

/// 主要功能的整合測試(smoke test):在模擬器或實機上啟動**真的 app**
/// (真的 Firebase、真的資料庫、真的播放器),依序驗證登入、歌曲清單、播放器。
/// 做法與前置條件見 plans/49-ci-github-runner-integration-tests.md。
///
/// 執行前要準備好:
/// - 測試帳號的帳密,用 `--dart-define=TEST_EMAIL=... --dart-define=TEST_PASSWORD=...`
///   帶入。帳號必須**先在 Firebase console 建好**:app 的 email 登入在帳號不存在時
///   會直接註冊,email 打錯會在正式專案多出一個帳號。
/// - 裝置的 `/sdcard/Music` 放了 `integration_test/assets/` 的兩個測試音檔,
///   且媒體庫已掃描到它們。
/// - app 已取得讀取音訊與通知的權限(系統的權限對話框不是 Flutter 畫面,測試點不到)。
///
/// 整份只有一個 `testWidgets`:`main()` 會初始化背景播放服務與資料庫,
/// 同一個 process 裡不能啟動第二次,所以各步驟在同一個案例裡依序進行。
const _email = String.fromEnvironment('TEST_EMAIL');
const _password = String.fromEnvironment('TEST_PASSWORD');

/// `integration_test/assets/` 兩個測試音檔的曲名(寫在音檔的 metadata 裡)。
const _fixtureTitles = {'Seek Test Alpha', 'Seek Test Bravo'};

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('主要功能:登入、歌曲清單、播放器', (tester) async {
    expect(
      _email,
      isNotEmpty,
      reason: '沒有帶入測試帳號:請加上 --dart-define=TEST_EMAIL=...',
    );
    expect(
      _password,
      isNotEmpty,
      reason: '沒有帶入測試密碼:請加上 --dart-define=TEST_PASSWORD=...',
    );

    late ProviderContainer container;

    // 點擊落空就直接失敗,不要只印警告、等到後面才在別的地方逾時。
    WidgetController.hitTestWarningShouldBeFatal = true;
    addTearDown(() => WidgetController.hitTestWarningShouldBeFatal = false);

    await _step(tester, '啟動 app', () async {
      // main() 會把 FlutterError.onError 換成 Crashlytics 的;測試框架要求案例
      // 結束時它維持原樣,而且換掉後畫面的錯誤不會讓測試失敗,所以啟動後還原。
      final originalOnError = FlutterError.onError;
      await app.main();
      FlutterError.onError = originalOnError;

      await tester.pumpUntilFound(
        find.byType(LibraryPage),
        reason: 'app 啟動後應停在媒體庫頁',
        timeout: const Duration(seconds: 60),
      );
      container = ProviderScope.containerOf(
        tester.element(find.byType(SeekPlayerApp)),
      );

      // 上一輪沒跑完可能留著登入狀態(本機重跑時);先登出,從未登入開始。
      final auth = container.read(authServiceProvider);
      if (auth.currentUser != null) {
        await auth.signOut();
        await tester.pumpFor(const Duration(seconds: 1));
      }
    });

    final auth = container.read(authServiceProvider);
    final router = container.read(routerProvider);
    final audio = container.read(audioPlayerServiceProvider);

    await _step(tester, '歌曲清單:出現事先放進裝置的測試音檔', () async {
      container
          .read(librarySectionProvider.notifier)
          .select(LibrarySection.localMusic);
      for (final title in _fixtureTitles) {
        await tester.pumpUntilFound(
          _trackTile(title),
          reason:
              '歌曲清單應出現「$title」。沒出現通常是測試音檔沒放進 /sdcard/Music、'
              '媒體庫還沒掃描,或 app 沒有讀取音訊的權限',
          timeout: const Duration(seconds: 60),
        );
      }
    });

    await _step(tester, '登入失敗:密碼錯誤時顯示錯誤、維持未登入', () async {
      await _openEmailForm(tester, router);
      await _submitEmailForm(tester, _email, '${_password}_wrong');

      final message = _l10n().account_invalid_credentials;
      await tester.pumpUntilFound(
        find.text(message),
        reason: '密碼錯誤應顯示「$message」',
      );
      expect(auth.currentUser, isNull);
      expect(find.byType(TryToSignInView), findsOneWidget);
    });

    await _step(tester, '登入:email 與密碼正確時進入已登入畫面', () async {
      await _submitEmailForm(tester, _email, _password);

      await tester.pumpUntilFound(
        find.byType(UserInfoView),
        reason: '登入成功後帳號頁應顯示使用者資訊',
        timeout: const Duration(seconds: 60),
      );
      // 斷言登入的就是測試帳號:email 打錯時 app 會註冊新帳號而不是失敗。
      expect(auth.currentUser?.email?.toLowerCase(), _email.toLowerCase());
      expect(find.text(auth.currentUser!.email!), findsWidgets);
      // 登入後的同步在背景套用,留一點時間再登出。
      await tester.pumpFor(const Duration(seconds: 3));
    });

    await _step(tester, '登出:回到未登入狀態', () async {
      router.go('/profile');
      await tester.pumpUntilFound(find.byType(ProfilePage), reason: '應回到「更多」頁');
      // 用 widget 找登出列,不用文字找:登入後的同步會套用雲端的設定,
      // 介面語言可能在這時換掉(見 [_l10n])。未登入時卡片裡沒有這一列。
      final signOut = find.descendant(
        of: find.byType(SignOutCard),
        matching: find.byType(ProfileTile),
      );
      await tester.tapWhenHittable(signOut, reason: '已登入時「更多」頁應有登出');

      await tester.pumpUntil(
        () => auth.currentUser == null,
        reason: '按下登出後應變成未登入',
      );
      await tester.pumpUntil(
        () => signOut.evaluate().isEmpty,
        reason: '登出後「更多」頁不應再顯示登出',
      );
    });

    late Track first;
    late Track second;

    await _step(tester, '播放:點曲目後開始播放,mini player 顯示該曲目', () async {
      router.go('/library');
      await tester.pumpUntilFound(find.byType(LibraryPage), reason: '應回到媒體庫頁');
      final tracks = container.read(localMusicTracksProvider(null));
      expect(tracks.length, greaterThanOrEqualTo(2), reason: '至少要有兩首曲目才測得到下一首');
      first = tracks[0];
      second = tracks[1];

      await tester.tapWhenHittable(_trackTileOf(first), reason: '清單第一首應在畫面上');

      await tester.pumpUntil(
        () => audio.playing && audio.player.position > _oneSecond,
        reason: '點曲目後應開始播放,播放位置要前進',
      );
      expect(_currentTitle(container), first.title);
      expect(
        find.descendant(
          of: find.byType(MiniPlayer),
          matching: find.byType(MiniPlayPauseButton),
        ),
        findsOneWidget,
      );
    });

    await _step(tester, '播放控制:mini player 暫停後位置不動,再按繼續播放', () async {
      final toggle = find.descendant(
        of: find.byType(MiniPlayPauseButton),
        matching: find.byType(IconButton),
      );
      await tester.tapWhenHittable(toggle, reason: 'mini player 應有播放 / 暫停鍵');
      await tester.pumpUntil(() => !audio.playing, reason: '按下後應暫停');
      await tester.pumpFor(const Duration(milliseconds: 500));
      final pausedAt = audio.player.position;
      await tester.pumpFor(const Duration(seconds: 2));
      expect(audio.player.position, pausedAt, reason: '暫停期間播放位置不應前進');

      await tester.tapWhenHittable(toggle, reason: 'mini player 應有播放 / 暫停鍵');
      await tester.pumpUntil(
        () => audio.playing && audio.player.position > pausedAt,
        reason: '再按一次應繼續播放',
      );
    });

    await _step(tester, '播放頁:點 mini player 展開,顯示進度條與控制列', () async {
      // 點曲名區(播放鍵以外的地方)才是展開。
      await tester.tapWhenHittable(
        find.descendant(
          of: find.byType(MiniPlayer),
          matching: find.byType(MarqueeText),
        ),
        reason: 'mini player 應顯示曲名',
      );
      await tester.pumpUntilFound(
        find.byType(PlayerPage),
        reason: '點 mini player 應展開播放頁',
      );
      await tester.pumpUntilFound(find.byType(SeekBar), reason: '播放頁應有進度條');
      expect(find.byType(PlayerControls), findsOneWidget);
    });

    await _step(tester, '下一首:播放頁按下一首後換到清單的下一首', () async {
      // 主控制列由左到右:上一首、快退、播放/暫停、快進、下一首。
      final next = find
          .descendant(
            of: find.byType(PlayerControls),
            matching: find.byType(IconButton),
          )
          .last;
      await tester.tapWhenHittable(next, reason: '播放頁控制列應有下一首');
      await tester.pumpUntil(
        () => _currentTitle(container) == second.title,
        reason: '按下一首後應換到「${second.title}」',
      );
      await tester.pumpUntil(
        () => audio.playing && audio.player.position > _oneSecond,
        reason: '換到下一首後應繼續播放',
      );
    });

    // 收尾:停止播放,不讓前景服務在測試結束後繼續播。
    await audio.pause();
    await tester.pumpFor(const Duration(milliseconds: 500));
  });
}

const _oneSecond = Duration(seconds: 1);

/// 執行一個步驟並在 log 標出名稱;失敗時先印出是哪一步、當下畫面上有什麼,
/// 再往外丟。
Future<void> _step(
  WidgetTester tester,
  String name,
  Future<void> Function() body,
) async {
  debugPrint('[smoke] ▶ $name');
  try {
    await body();
  } catch (_) {
    debugPrint('[smoke] ✗ 失敗的步驟:$name');
    _dumpScreen(tester);
    rethrow;
  }
  debugPrint('[smoke] ✓ $name');
}

/// 把當下的畫面狀態印到 log:測試結束後 app 就被移除了,事後截不到圖,
/// 所以失敗的當下先留下線索(所在路徑、語言、鍵盤、畫面上的文字)。
void _dumpScreen(WidgetTester tester) {
  try {
    final context = rootNavigatorKey.currentContext;
    if (context != null) {
      final uri = GoRouter.of(context).routerDelegate.currentConfiguration.uri;
      final media = MediaQuery.of(context);
      debugPrint(
        '[smoke]   路徑:$uri,語言:${Localizations.localeOf(context)},'
        '畫面:${media.size},鍵盤高度:${media.viewInsets.bottom}',
      );
    }
    final texts = find
        .byType(Text)
        .evaluate()
        .map((element) {
          final text = element.widget as Text;
          return text.data ?? text.textSpan?.toPlainText() ?? '';
        })
        .where((text) => text.trim().isNotEmpty)
        .take(80)
        .join(' | ');
    debugPrint('[smoke]   畫面上的文字:$texts');
  } catch (e) {
    debugPrint('[smoke]   (無法取得畫面狀態:$e)');
  }
}

/// 目前介面語言的翻譯。**每次用到都重新取**,不要在開頭存起來:
/// 登入後的同步會套用測試帳號在雲端的設定(含介面語言),語言可能中途換掉,
/// 存起來的那份就對不上畫面了。
AppLocalizations _l10n() =>
    AppLocalizations.of(rootNavigatorKey.currentContext!)!;

/// 歌曲清單中曲名為 [title] 的那一列。
Finder _trackTile(String title) => find.byWidgetPredicate(
  (widget) => widget is TrackListTile && widget.track.title == title,
  description: '曲名為「$title」的曲目列',
);

/// 歌曲清單中 [track] 的那一列。
Finder _trackTileOf(Track track) => find.byWidgetPredicate(
  (widget) => widget is TrackListTile && widget.track.trackId == track.trackId,
  description: '曲目「${track.title}」的那一列',
);

/// 播放器目前曲目的曲名;沒有曲目時為 null。
String? _currentTitle(ProviderContainer container) =>
    container.read(currentMediaItemProvider).valueOrNull?.title;

/// 進帳號頁並展開 email 登入表單。
Future<void> _openEmailForm(WidgetTester tester, GoRouter router) async {
  router.go('/profile/account');
  await tester.pumpUntilFound(
    find.byType(TryToSignInView),
    reason: '未登入時帳號頁應顯示登入選項',
  );
  await tester.tapWhenHittable(
    find.widgetWithText(SignInButton, _l10n().account_method_email),
    reason: '登入選項應有 email 登入',
  );
  await tester.pumpUntil(
    () => find.byType(TextField).evaluate().length == 2,
    reason: '選 email 登入後應展開 email 與密碼兩個輸入框',
  );
}

/// 在已展開的 email 表單填入帳密並按登入。
Future<void> _submitEmailForm(
  WidgetTester tester,
  String email,
  String password,
) async {
  final fields = find.byType(TextField);
  await tester.enterText(fields.at(0), email);
  await tester.enterText(fields.at(1), password);
  await tester.pump(const Duration(milliseconds: 300));

  // 頁面標題也是同一段「登入」文字,所以限定在按鈕上找。
  await tester.tapWhenHittable(
    find.widgetWithText(SignInButton, _l10n().account_sign_in),
    reason: 'email 表單應有登入按鈕',
  );
}
