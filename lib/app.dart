import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:seek_player/core/backup/google_drive_backup_service.dart'; // Google Drive 備份暫停
import 'package:seek_player/core/sync/sync_service.dart';
import 'package:seek_player/features/lyrics/background/lyrics_background_runner.dart';
import 'package:seek_player/features/lyrics/providers/lyrics_pending_sync_service.dart';
import 'package:seek_player/features/player/providers/external_file_open_service.dart';
import 'package:seek_player/l10n/app_localizations.dart';
import 'package:seek_player/router/app_router.dart';
import 'package:seek_player/router/back_button_dispatcher_provider.dart';
import 'package:seek_player/shared/keyboard.dart';
import 'package:seek_player/shared/providers/settings_controller.dart';
import 'package:seek_player/shared/theme/app_theme.dart';
import 'package:seek_player/shared/widgets/app_status_layer.dart';

class SeekPlayerApp extends ConsumerWidget {
  const SeekPlayerApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Google Drive 備份暫停,改回 Firestore 同步(見 SyncService)。
    // ref.watch(googleDriveBackupServiceProvider);
    ref.watch(syncServiceProvider);
    // 註冊背景歌詞任務的事件 port:即使任務是上個 app instance 發起
    // (滑掉後由前景服務續跑),完成事件也能刷新歌詞與同步 flag。
    ref.watch(lyricsBackgroundRunnerProvider);
    // 常駐監聽本地待同步的 trackId 清單,狀態轉終態時把結果同步回本機
    // 並移除清單項目,跨 app 重啟也能接續(見 lyricsPendingSyncServiceProvider)。
    ref.watch(lyricsPendingSyncServiceProvider);
    // 接住從檔案管理員等 App「開啟工具」／分享叫進來的音訊檔，見
    // ExternalFileOpenService。
    ref.watch(externalFileOpenServiceProvider);
    // 只訂閱 MaterialApp 用到的欄位:調快轉秒數等其他設定不必重建整個 app
    // (也省掉重新產生兩份 ThemeData)。
    final locale = ref.watch(
      settingsControllerProvider.select((s) => s.locale),
    );
    final seedColor = ref.watch(
      settingsControllerProvider.select((s) => s.seedColor),
    );
    final themeMode = ref.watch(
      settingsControllerProvider.select((s) => s.themeMode),
    );
    final router = ref.watch(routerProvider);
    // 不用 routerConfig,改分別傳入以換掉返回鍵 dispatcher,
    // 見 SafeRootBackButtonDispatcher。
    final backButtonDispatcher = ref.watch(backButtonDispatcherProvider);

    return MaterialApp.router(
      onGenerateTitle: (context) => AppLocalizations.of(context)!.app_title,
      debugShowCheckedModeBanner: false,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: locale,
      theme: AppTheme.light(seedColor),
      darkTheme: AppTheme.dark(seedColor),
      themeMode: themeMode,
      routerDelegate: router.routerDelegate,
      routeInformationParser: router.routeInformationParser,
      routeInformationProvider: router.routeInformationProvider,
      backButtonDispatcher: backButtonDispatcher,
      // 點擊輸入 UI 以外的空白處就收鍵盤(各 TextField 另外用
      // onTapOutside 處理會吃掉手勢的元件,見 dismissKeyboardOnTapOutside)。
      // 離線 / 更新提示與資料遷移 loading 統一由 AppStatusLayer 疊上。
      // 全域關掉 Material Tooltip 的氣泡(滑鼠停留與長按都不顯示),
      // `tooltip:` 仍保留作為螢幕閱讀器的語意標籤。個別需要氣泡的地方
      // 再用 TooltipVisibility(visible: true) 包回來。
      builder: (context, child) => TooltipVisibility(
        visible: false,
        child: GestureDetector(
          behavior: HitTestBehavior.translucent,
          onTap: dismissKeyboard,
          child: AppStatusLayer(child: child!),
        ),
      ),
    );
  }
}
