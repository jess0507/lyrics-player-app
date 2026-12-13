import 'dart:ui';

import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart' show FlutterError, kReleaseMode;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:just_audio_background/just_audio_background.dart';
import 'package:seek_player/app.dart';
import 'package:seek_player/core/analytics/analytics_reporter.dart';
import 'package:seek_player/core/backup/backup_state_store.dart';
import 'package:seek_player/core/crash_reporter.dart';
import 'package:seek_player/core/firebase_available_provider.dart';
import 'package:seek_player/core/storage/app_database.dart';
import 'package:seek_player/core/storage/app_database_provider.dart';
import 'package:seek_player/core/storage/legacy_isar/legacy_isar_import.dart';
import 'package:seek_player/core/storage/preferences_service.dart';
import 'package:seek_player/core/storage/track_entity_migration.dart';
import 'package:seek_player/features/bookmarks/services/bookmark_repository.dart';
import 'package:seek_player/features/playlists/services/playlist_repository.dart';
import 'package:seek_player/firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 無邊框(edge-to-edge)顯示：targetSdk 36 讓 Android 15+ 由系統強制開啟，
  // 但 Android 14 以下不會，Play Console 會警告「不會向所有使用者顯示無邊框
  // 畫面」。這裡明確開啟並把系統列塗成透明，讓各版本表現一致。
  // (Android 15+ 已忽略 statusBarColor / navigationBarColor，僅對舊版生效。)
  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      systemNavigationBarColor: Colors.transparent,
      systemNavigationBarDividerColor: Colors.transparent,
    ),
  );

  // 背景播放 / 通知列控制。
  await JustAudioBackground.init(
    androidNotificationChannelId: 'com.example.seek_player.audio',
    androidNotificationChannelName: 'Lyrics Player',
    androidNotificationOngoing: false,
  );

  // Firebase 初始化失敗（未設定 / 無網路）時不應阻擋 App 啟動。
  var firebaseAvailable = false;
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    // App Check:後端 callable(generate_lyrics / align_lyrics)有開
    // enforcement,未送有效 token 會被映成 UNAVAILABLE。release 走 Play
    // Integrity,debug build 走 debug provider(需在 Firebase Console
    // 註冊裝置印出的 debug token 才能通過)。
    await FirebaseAppCheck.instance.activate(
      providerAndroid: kReleaseMode
          ? const AndroidPlayIntegrityProvider()
          : const AndroidDebugProvider(),
    );

    // Crashlytics:debug build 不上報以免污染資料,release 才收集。
    // Flutter 框架同步錯誤與非同步(PlatformDispatcher)錯誤都轉送。
    await FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(
      kReleaseMode,
    );
    FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;
    PlatformDispatcher.instance.onError = (error, stack) {
      FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
      return true;
    };
    // 回報帶上登入使用者的 uid,方便在 Crashlytics 對回特定帳號。
    bindCrashUserIdentifier();
    // Google Analytics:同樣綁 uid,讓 GA 的使用者數以帳號去重。
    // 收集開關在 AndroidManifest(debug build 關閉)。
    bindAnalyticsUserId();

    firebaseAvailable = true;
  } catch (e, s) {
    reportError(e, s, reason: 'Firebase 初始化失敗，帳戶功能停用');
  }

  final prefs = await PreferencesService.create();
  final db = await openAppDatabase();
  // 舊版 Isar 資料一次性匯入 drift(之後的啟動直接略過)。
  final imported = await importLegacyIsarIfNeeded(db, prefs);
  if (imported == LegacyIsarImportResult.noLegacyData) {
    // 全新安裝沒有舊格式 trackId 的資料,不必跑 TrackEntityMigration。
    await prefs.setBool(trackIdentityMigrationDoneKey, true);
  }
  final backupState = BackupStateStore(prefs);

  // 確保預設「我的最愛」/「最近播放」/「有歌詞」/「書籤」清單存在(DB 內存名僅作 fallback,
  // UI 顯示在地化名稱)。
  final playlistRepository = PlaylistRepository(db, backupState);
  await playlistRepository.ensureDefaultFavorites();
  await playlistRepository.ensureDefaultRecentlyPlayed();
  await playlistRepository.ensureDefaultReservedPlaylists();

  // 替加入 uuid 欄位之前建立的舊書籤補上 uuid。
  await BookmarkRepository(db, backupState).ensureUuids();

  runApp(
    ProviderScope(
      overrides: [
        preferencesServiceProvider.overrideWithValue(prefs),
        appDatabaseProvider.overrideWithValue(db),
        firebaseAvailableProvider.overrideWithValue(firebaseAvailable),
      ],
      child: const SeekPlayerApp(),
    ),
  );
}
