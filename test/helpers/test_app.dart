import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:seek_player/core/audio/audio_player_service.dart';
import 'package:seek_player/core/storage/preferences_service.dart';
import 'package:seek_player/features/bookmarks/models/bookmark_entity.dart';
import 'package:seek_player/features/bookmarks/services/bookmark_repository.dart';
import 'package:seek_player/features/cover/providers/track_artwork_provider.dart';
import 'package:seek_player/features/lyrics/models/lyrics_entity.dart';
import 'package:seek_player/features/music_list/models/track.dart';
import 'package:seek_player/features/music_list/providers/music_library.dart';
import 'package:seek_player/features/output/providers/lyrics_entities_provider.dart';
import 'package:seek_player/features/player/providers/current_media_item_provider.dart';
import 'package:seek_player/features/player/providers/current_track_id_provider.dart';
import 'package:seek_player/features/player/providers/playback_controller.dart';
import 'package:seek_player/features/playlists/models/playlist_entity.dart';
import 'package:seek_player/features/playlists/services/playlist_repository.dart';
import 'package:just_audio_background/just_audio_background.dart';
import 'package:just_audio/just_audio.dart';
import 'package:seek_player/features/player/providers/player_page_controller.dart';
import 'package:seek_player/core/auth/auth_state_provider.dart';
import 'package:seek_player/core/firebase_available_provider.dart';
import 'package:seek_player/core/sync/sync_service.dart';
import 'package:seek_player/features/cover/providers/track_cover_provider.dart';
import 'package:seek_player/features/profile/about/providers/app_version_provider.dart';
import 'package:seek_player/features/profile/reset/app_data_reset_service.dart';
import 'package:seek_player/features/profile/statistics/models/daily_track_stat_entity.dart';
import 'package:seek_player/features/profile/statistics/services/statistics_service.dart';
import 'package:seek_player/features/tools/services/track_file_matcher.dart';
import 'package:seek_player/shared/providers/settings_controller.dart';
import 'package:seek_player/features/tools/models/track_file_stat.dart';
import 'package:seek_player/features/tools/models/track_play_stat.dart';
import 'package:seek_player/features/tools/providers/track_file_stats_provider.dart';
import 'package:seek_player/features/tools/providers/track_play_stats_provider.dart';
import 'package:seek_player/l10n/app_localizations.dart';
import 'package:seek_player/router/app_router.dart';
import 'package:seek_player/shared/l10n_lookup.dart';
import 'package:seek_player/shared/theme/app_theme.dart';
import 'package:seek_player/shared/widgets/track_list_tile.dart';

import 'fake_app_data_reset_service.dart';
import 'fake_audio_player_service.dart';
import 'fake_bookmark_repository.dart';
import 'fake_music_library.dart';
import 'fake_playback_controller.dart';
import 'fake_player_page_controller.dart';
import 'fake_playlist_repository.dart';
import 'fake_statistics_controller.dart';
import 'fake_sync_service.dart';
import 'fake_track_file_matcher.dart';
import 'fake_user.dart';
import 'mock_permission_channel.dart';

/// 「媒體庫」停在哪個區塊的偏好設定 key 與值(見 LibrarySectionController)。
const librarySectionPrefKey = 'library.section';
const librarySectionPlaylists = 'playlists';
const librarySectionFolders = 'folders';

/// 播放清單 / 資料夾區塊排序的偏好設定 key(見 CollectionSortController)。
const playlistsSortPrefKey = 'library.sort.section.playlists';
const foldersSortPrefKey = 'library.sort.section.folders';

/// 各資料夾最近播放時間的偏好設定 key(見 FolderLastPlayedController)。
const folderLastPlayedPrefKey = 'library.folders.lastPlayed';

/// 搜尋紀錄的偏好設定 key(見 SearchHistoryController)。
const searchHistoryPrefKey = 'search.history';

/// 單一資料夾曲目排序的偏好設定 key(見 LocalMusicSortController)。
String folderSortPrefKey(String folderPath) =>
    'library.sort.folder.$folderPath';

/// 進行中歌詞任務的偏好設定 key(見 LyricsPendingSyncStore)。
const pendingLyricsJobsPrefKey = 'lyrics.pendingSyncJobs';

/// 設定頁各項設定的偏好設定 key(見 SettingsController)。
const localePrefKey = 'settings.locale';
const themeModePrefKey = 'settings.themeMode';
const seedColorPrefKey = 'settings.seedColor';
const useGradientPrefKey = 'settings.useGradient';
const gradientFromCoverPrefKey = 'settings.gradientFromCover';
const playerDefaultTabPrefKey = 'settings.playerDefaultTab';

/// 測試預設的 app 版本字串(「關於」頁與「更多」頁顯示)。
const testAppVersion = 'v1.2.3 (45)';

/// 「全部歌曲」排序的偏好設定 key(見 LocalMusicSortController)。
const songsSortPrefKey = 'library.sort.all';

/// 一個測試畫面要用到的假資料。
class TestAppData {
  const TestAppData({
    this.tracks = const [],
    this.libraryLoading,
    this.playlists = const [],
    this.fileStats = const {},
    this.playStats = const {},
    this.bookmarks = const [],
    this.lyrics = const [],
    this.stats = const [],
    this.firebaseAvailable = false,
    this.user,
    this.appVersion = testAppVersion,
    this.currentTrackId,
    this.nowPlaying,
    this.playing = false,
    this.processingState = ProcessingState.ready,
    this.position = Duration.zero,
    this.prefs = const {},
    this.audioPermissionGranted = true,
  });

  /// 音樂庫掃到的曲目(依掃描順序)。
  final List<Track> tracks;

  /// 不為 null 時音樂庫停在載入中,直到這個 Future 完成([tracks] 不使用)。
  final Future<List<Track>>? libraryLoading;

  /// 播放清單 repository 的初始內容。
  final List<PlaylistEntity> playlists;

  /// 檔案 stat(`filePath → stat`),「加入時間」排序用。
  final Map<String, TrackFileStat> fileStats;

  /// 播放紀錄(`trackId → 紀錄`),「最近播放 / 播放次數」排序用。
  final Map<String, TrackPlayStat> playStats;

  /// 本機全部書籤。
  final List<BookmarkEntity> bookmarks;

  /// 本機全部有內容的歌詞。
  final List<LyricsEntity> lyrics;

  /// 聆聽統計的每日 × 每首歌記錄。
  final List<DailyTrackStatEntity> stats;

  /// Firebase 是否可用;false 時帳號相關功能停用(與正式 app 的預設相同)。
  final bool firebaseAvailable;

  /// 已登入的使用者;null 為未登入。只有 [firebaseAvailable] 時才有意義。
  final FakeUser? user;

  /// app 版本字串。
  final String appVersion;

  /// 目前播放中的曲目 id:只讓曲目清單標示「播放中的那一列」,mini player
  /// 不顯示。要連 mini player 一起出現用 [nowPlaying]。
  final String? currentTrackId;

  /// 播放器目前載入的曲目;不為 null 時 mini player 會顯示,
  /// 曲目清單也會標示這一首。
  final Track? nowPlaying;

  /// 播放器是否正在播放(false 為暫停)。
  final bool playing;

  /// 播放器的處理狀態;`loading` 時 mini player 的播放鍵改成轉圈。
  final ProcessingState processingState;

  /// 目前的播放位置(總長取 [nowPlaying] 的時長)。
  final Duration position;

  /// SharedPreferences 的初始內容(例如一開始停在哪個區塊、記住的排序)。
  final Map<String, Object> prefs;

  /// 讀取音訊的權限是否已授權。
  final bool audioPermissionGranted;
}

/// [pumpApp] 起好的測試 app:各個 fake 與常用物件。
class TestApp {
  TestApp({
    required this.container,
    required this.library,
    required this.playlists,
    required this.playback,
    required this.bookmarks,
    required this.statistics,
    required this.sync,
    required this.appDataReset,
    required this.fileMatcher,
    required this.audio,
    required this.playerPage,
    required this.prefs,
    required StreamController<MediaItem?> nowPlaying,
  }) : _nowPlaying = nowPlaying;

  final ProviderContainer container;
  final FakeMusicLibrary library;
  final FakePlaylistRepository playlists;
  final FakePlaybackController playback;
  final FakeBookmarkRepository bookmarks;
  final FakeStatisticsController statistics;
  final FakeSyncService sync;
  final FakeAppDataResetService appDataReset;
  final FakeTrackFileMatcher fileMatcher;
  final FakeAudioPlayerService audio;
  final FakePlayerPageController playerPage;
  final PreferencesService prefs;
  final StreamController<MediaItem?> _nowPlaying;

  /// 模擬播放器換到 [track](null 為清空,mini player 消失)。
  void setNowPlaying(Track? track) =>
      _nowPlaying.add(track == null ? null : mediaItemOf(track));

  /// 目前路由的路徑(不含 query)。只反映 `context.go` 的導頁;
  /// `context.push` 疊上去的頁面不會改變它,那種情況改斷言頁面的型別。
  String get location => router.routerDelegate.currentConfiguration.uri.path;

  GoRouter get router => container.read(routerProvider);
}

/// 測試畫面的語系與字串:斷言用 `l10n.xxx` 取字串,不寫死英文。
const testLocale = Locale('en');
final AppLocalizations l10n = lookupL10n(testLocale);

/// 以 [data] 的假資料起 app(真的 router、主題與 l10n),給 [location] 則先
/// 導到該路由;[settle] 為 false 時不等動畫結束(畫面有轉圈等無限動畫時用)。
///
/// 畫面尺寸設為 400×1000 的手機比例,清單不必捲動就看得到全部項目。
Future<TestApp> pumpApp(
  WidgetTester tester,
  TestAppData data, {
  String? location,
  bool settle = true,
}) async {
  tester.view
    ..physicalSize = const Size(1200, 3000)
    ..devicePixelRatio = 3;
  addTearDown(tester.view.reset);

  mockAudioPermission(tester, granted: data.audioPermissionGranted);
  SharedPreferences.setMockInitialValues({...data.prefs});
  final prefs = await PreferencesService.create();

  final loading = data.libraryLoading;
  final library = loading == null
      ? FakeMusicLibrary(data.tracks)
      : FakeMusicLibrary.loading(loading);
  final playlists = FakePlaylistRepository(data.playlists);
  final playback = FakePlaybackController();
  final bookmarks = FakeBookmarkRepository(data.bookmarks);
  final statistics = FakeStatisticsController(data.stats);
  final sync = FakeSyncService();
  final appDataReset = FakeAppDataResetService();
  final fileMatcher = FakeTrackFileMatcher();
  final playerPage = FakePlayerPageController();
  final audio = FakeAudioPlayerService(
    playing: data.playing,
    processingState: data.processingState,
    position: data.position,
    duration: data.nowPlaying?.duration ?? Duration.zero,
  );
  final nowPlaying = StreamController<MediaItem?>.broadcast();
  addTearDown(nowPlaying.close);
  final initialItem = data.nowPlaying == null
      ? null
      : mediaItemOf(data.nowPlaying!);

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        preferencesServiceProvider.overrideWithValue(prefs),
        musicLibraryProvider.overrideWith(() => library),
        playlistRepositoryProvider.overrideWithValue(playlists),
        playbackControllerProvider.overrideWithValue(playback),
        audioPlayerServiceProvider.overrideWithValue(audio),
        // 先送 data.nowPlaying(null 時 mini player 不顯示),之後跟著
        // TestApp.setNowPlaying 換歌。
        currentMediaItemProvider.overrideWith(
          (ref) => Stream.multi((controller) {
            controller.add(initialItem);
            final sub = nowPlaying.stream.listen(controller.add);
            controller.onCancel = sub.cancel;
          }),
        ),
        currentTrackIdProvider.overrideWith(
          (ref) =>
              ref.watch(currentMediaItemProvider).valueOrNull?.id ??
              data.currentTrackId,
        ),
        playerPageControllerProvider.overrideWith(() => playerPage),
        trackFileStatsProvider.overrideWith((ref) async => data.fileStats),
        trackPlayStatsProvider.overrideWithValue(data.playStats),
        // 不走內嵌封面的 plugin,縮圖一律顯示佔位圖。
        trackArtworkProvider.overrideWith((ref, trackId) async => null),
        // 自訂封面存在資料庫,測試一律當作沒有。
        trackCoverProvider.overrideWith((ref, trackId) async => null),
        bookmarkRepositoryProvider.overrideWithValue(bookmarks),
        statisticsControllerProvider.overrideWith(() => statistics),
        syncServiceProvider.overrideWithValue(sync),
        appDataResetServiceProvider.overrideWithValue(appDataReset),
        trackFileMatcherProvider.overrideWithValue(fileMatcher),
        appVersionProvider.overrideWith((ref) async => data.appVersion),
        firebaseAvailableProvider.overrideWithValue(data.firebaseAvailable),
        authStateProvider.overrideWith((ref) => Stream.value(data.user)),
        lyricsEntitiesProvider.overrideWith((ref) => Stream.value(data.lyrics)),
      ],
      child: const _TestApp(),
    ),
  );
  final container = ProviderScope.containerOf(
    tester.element(find.byType(_TestApp)),
  );
  final app = TestApp(
    container: container,
    library: library,
    playlists: playlists,
    playback: playback,
    bookmarks: bookmarks,
    statistics: statistics,
    sync: sync,
    appDataReset: appDataReset,
    fileMatcher: fileMatcher,
    audio: audio,
    playerPage: playerPage,
    prefs: prefs,
    nowPlaying: nowPlaying,
  );

  // 第一幀之後 stream / future 的 provider 才有值。
  await tester.pump();
  if (location != null) app.router.go(location);
  if (settle) {
    await tester.pumpAndSettle();
  } else {
    await tester.pump();
  }
  return app;
}

/// 精簡版的 app 外殼:只有 router、主題與 l10n,不啟動同步、背景歌詞任務等
/// 常駐服務(那些在 SeekPlayerApp)。
class _TestApp extends ConsumerWidget {
  const _TestApp();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      routerConfig: ref.watch(routerProvider),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      // 語言設定頁選了語言,畫面要跟著換;沒選(跟隨系統)時用測試語系。
      locale:
          ref.watch(settingsControllerProvider.select((s) => s.locale)) ??
          testLocale,
      theme: AppTheme.light(AppColorSeed.defaultSeed),
      // 比照正式 app:關掉 Tooltip 的氣泡,長按才不會冒出提示文字。
      builder: (context, child) =>
          TooltipVisibility(visible: false, child: child!),
    );
  }
}

/// 播放器替 [track] 建的媒體資訊(比照 AudioPlayerService:沒有歌手時為空字串)。
MediaItem mediaItemOf(Track track) => MediaItem(
  id: track.trackId,
  title: track.title,
  artist: track.artist ?? '',
  duration: track.duration,
);

/// 畫面上曲目列的標題,由上到下。
List<String> trackTitles(WidgetTester tester) => [
  for (final tile in tester.widgetList<TrackListTile>(
    find.byType(TrackListTile),
  ))
    tile.track.title,
];

/// 目前開著的底部表單裡的 [matching]。
Finder inSheet(Finder matching) =>
    find.descendant(of: find.byType(BottomSheet), matching: matching);

/// 目前開著的對話框裡的 [matching]。
Finder inDialog(Finder matching) =>
    find.descendant(of: find.byType(AlertDialog), matching: matching);

/// 在畫面上(唯一的)輸入框輸入 [text] 並等畫面更新。
Future<void> enterTextAndSettle(WidgetTester tester, String text) async {
  await tester.enterText(find.byType(TextField), text);
  await tester.pumpAndSettle();
}

/// tooltip 為 [tooltip] 的圖示按鈕。
/// 測試外殼關掉了 tooltip,`find.byTooltip` 找不到,改比對按鈕自己的屬性。
Finder iconButtonWithTooltip(String tooltip) => find.byWidgetPredicate(
  (widget) => widget is IconButton && widget.tooltip == tooltip,
);

/// 點一下 [finder] 並等動畫結束。
Future<void> tapAndSettle(WidgetTester tester, Finder finder) async {
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

/// 長按 [finder] 並等動畫結束。
Future<void> longPressAndSettle(WidgetTester tester, Finder finder) async {
  await tester.longPress(finder);
  await tester.pumpAndSettle();
}

/// 確認畫面上有內容為 [message] 的 toast,並等它消失
/// (toast 會停留幾秒,不等完測試結束時會有殘留的 timer)。
Future<void> expectToast(WidgetTester tester, String message) async {
  expect(find.text(message), findsOneWidget);
  await tester.pump(const Duration(seconds: 4));
  await tester.pumpAndSettle();
  expect(find.text(message), findsNothing);
}
