import 'dart:async';
import 'dart:isolate';
import 'dart:ui';

import 'package:flutter/foundation.dart' show debugPrint;
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:seek_player/core/backup/backup_state_store.dart';
import 'package:seek_player/core/permissions/permission_service.dart';
import 'package:seek_player/core/storage/app_database_provider.dart';
import 'package:seek_player/features/lyrics/providers/track_lyrics_provider.dart';
import 'package:seek_player/features/lyrics/background/lyrics_background_running.dart';
// 靜態參照背景進入點,確保其所在 library 被納入 AOT 編譯
// (native 端以函式名啟動,若無任何 import 參照會被整包略過)。
// ignore: unused_import
import 'package:seek_player/features/lyrics/background/lyrics_background_main.dart'
    show lyricsBackgroundMain;
import 'package:seek_player/features/lyrics/background/lyrics_background_protocol.dart';

/// 背景任務的最終結果。
enum LyricsBackgroundStatus { success, error, cancelled, busy }

class LyricsBackgroundResult {
  const LyricsBackgroundResult(this.status, [this.errorName, this.activeTitle]);

  final LyricsBackgroundStatus status;

  /// [LyricsBackgroundStatus.error] 時對應 service 錯誤 enum 的 name。
  final String? errorName;

  /// [errorName] 為 busy(後端回報有別首歌正在處理中)時,該曲的曲名。
  final String? activeTitle;
}

/// 追蹤中的單一背景任務(一次只允許一件)。
class _ActiveTask {
  _ActiveTask(this.request, this.onStep);

  final LyricsBackgroundRequest request;
  final void Function(String stepName)? onStep;
  final completer = Completer<LyricsBackgroundResult>();
}

/// main isolate 端的背景歌詞任務入口:
/// - [run] 啟動 LyricsBackgroundService(Android 前景服務)並等待結果,
///   進度經 onStep 回抛給 controller(app 在前景時驅動進度對話框)。
/// - 常駐監聽背景 isolate 的事件 port;即使發起任務的 app instance 已被
///   滑掉、之後重新開啟,done 事件仍會 invalidate 歌詞 provider 並補記
///   同步 flag(背景 isolate 寫的 SharedPreferences 不會反映到 main
///   isolate 的快取,故這裡再 mark 一次,下次回前景 Drive 備份才會推)。
///
/// app.dart 以 `ref.watch` 令本 provider 隨 app 啟動即註冊事件 port。
class LyricsBackgroundRunner {
  LyricsBackgroundRunner(this._ref) {
    IsolateNameServer.removePortNameMapping(lyricsBackgroundPortName);
    IsolateNameServer.registerPortWithName(
      _port.sendPort,
      lyricsBackgroundPortName,
    );
    final sub = _port.listen((message) {
      if (message is String) {
        _onEvent(LyricsBackgroundEvent.fromJsonString(message));
      }
    });
    _ref.onDispose(() {
      sub.cancel();
      _port.close();
      IsolateNameServer.removePortNameMapping(lyricsBackgroundPortName);
    });
    // app 重啟時校正執行中狀態:任務可能由上一個 app instance 發起,
    // 服務還在跑(測試等沒有此 channel 的環境,MissingPluginException 靜默略過)。
    _launcher
        .invokeMethod<bool>('isRunning')
        .then((running) {
          if (running == true) _setRunning(true);
        })
        .catchError((_) {});
  }

  static const _launcher = MethodChannel(lyricsBackgroundLauncherChannelName);

  final Ref _ref;
  final _port = ReceivePort();
  _ActiveTask? _active;

  /// 啟動背景任務並等待結果。已有任務在跑(含 native 端判定)回 busy。
  Future<LyricsBackgroundResult> run(
    LyricsBackgroundRequest request, {
    void Function(String stepName)? onStep,
  }) async {
    if (_active != null) {
      return const LyricsBackgroundResult(LyricsBackgroundStatus.busy);
    }
    // 先佔位再 await:權限請求與服務啟動期間若再進來一次(連點、另一首歌
    // 同時送出)要回 busy,否則會重複請求權限,permission_handler 直接丟
    // "already running"。
    final task = _ActiveTask(request, onStep);
    _active = task;
    try {
      await _requestNotificationPermission();

      debugPrint(
        '[LyricsBgRunner] 啟動前景服務 mode=${request.mode.name} '
        'trackId=${request.trackId}',
      );
      final started = await _launcher.invokeMethod<bool>(
        'start',
        request.toJsonString(),
      );
      if (started != true) {
        debugPrint('[LyricsBgRunner] 服務已有任務執行中,回報 busy');
        _release(task);
        return const LyricsBackgroundResult(LyricsBackgroundStatus.busy);
      }
    } catch (_) {
      // 啟動失敗要放掉佔位,否則之後每次都回 busy。
      _release(task);
      rethrow;
    }
    _setRunning(true);
    // 安全網:服務端另有 20 分鐘自停,這裡稍寬,避免服務被系統回收後
    // 呼叫端永遠等不到結果。
    return task.completer.future.timeout(
      const Duration(minutes: 25),
      onTimeout: () {
        _active = null;
        _setRunning(false);
        return const LyricsBackgroundResult(
          LyricsBackgroundStatus.error,
          'unknown',
        );
      },
    );
  }

  void _release(_ActiveTask task) {
    if (identical(_active, task)) _active = null;
  }

  /// Android 13+ 通知權限;拒絕或請求失敗都不阻擋任務(服務照跑,只是
  /// 看不到通知)。別處(例如音訊權限)的請求還沒結束時 permission_handler
  /// 會丟 PlatformException,這裡吞掉,不讓它中斷歌詞任務。
  Future<void> _requestNotificationPermission() async {
    try {
      await permissionService.requestNotificationPermission();
    } on PlatformException catch (e) {
      debugPrint('[LyricsBgRunner] 通知權限請求略過: ${e.message}');
    }
  }

  void _onEvent(LyricsBackgroundEvent event) {
    debugPrint(
      '[LyricsBgRunner] 事件 ${event.type.name} trackId=${event.trackId}'
      '${event.stepName != null ? ' step=${event.stepName}' : ''}'
      '${event.errorName != null ? ' error=${event.errorName}' : ''}',
    );
    if (event.type != LyricsBackgroundEventType.step) {
      // 背景 isolate 用自己的資料庫連線寫入,這一邊的 watch() 收不到通知:
      // 任務結束(成功 / 失敗 / 取消都會動到歌詞的 jobId 或內容)時手動標記,
      // 讓監聽歌詞 / 曲目的查詢重讀。
      final db = _ref.read(appDatabaseProvider);
      db.markTablesUpdated([db.trackLyrics, db.tracks]);
    }
    switch (event.type) {
      case LyricsBackgroundEventType.step:
        final step = event.stepName;
        if (step != null) _active?.onStep?.call(step);
      case LyricsBackgroundEventType.done:
        // 不論任務是否由本 app instance 發起都要刷新:結果已由背景
        // isolate 寫入資料庫,這裡讓 UI 重讀並標記歌詞待推(回前景時備份)。
        _ref.invalidate(trackLyricsProvider(event.trackId));
        _ref.read(backupStateStoreProvider).markLyricsModified();
        _complete(const LyricsBackgroundResult(LyricsBackgroundStatus.success));
      case LyricsBackgroundEventType.error:
        // 不在此上報 Crashlytics:service 層(compress / upload / callable /
        // 回應解析)已各自上報一次,這裡再報會讓同一次失敗重複兩份。
        _complete(
          LyricsBackgroundResult(
            LyricsBackgroundStatus.error,
            event.errorName,
            event.activeTitle,
          ),
        );
      case LyricsBackgroundEventType.cancelled:
        _complete(
          const LyricsBackgroundResult(LyricsBackgroundStatus.cancelled),
        );
    }
  }

  void _complete(LyricsBackgroundResult result) {
    final task = _active;
    _active = null;
    _setRunning(false);
    if (task != null && !task.completer.isCompleted) {
      task.completer.complete(result);
    }
  }

  void _setRunning(bool value) =>
      _ref.read(lyricsBackgroundRunningProvider.notifier).set(value);

  /// app 內取消按鈕呼叫:比對 [trackId] 與目前 active 任務相符才轉呼 native
  /// (效果同通知列取消動作),避免誤取消到別首歌的本機工作。不相符或沒有
  /// active 任務(本機階段已經跑完,工作已在後端)就直接略過,不呼叫 native。
  /// native 端之後會走既有的 cancel 事件流程(見 [_onEvent])自行收尾。
  Future<void> cancel(String trackId) async {
    if (_active?.request.trackId != trackId) return;
    await _launcher.invokeMethod<void>('cancel').catchError((_) {});
  }

  /// 發 / 更新最終確認通知(同一個原生通知 id,取代前景服務結束時貼的
  /// 「已送出請求」那則)。跟前景服務本身無關,走 app 常駐的 launcher
  /// channel,即使服務早就 stop 了也能呼叫——`LyricsPendingSyncService`
  /// 偵測到 Firestore 轉終態時呼叫。非 Android 無此 channel,
  /// MissingPluginException 靜默略過。
  Future<void> notifyResult({required String title, required String text}) =>
      _launcher
          .invokeMethod<void>('notifyResult', {'title': title, 'text': text})
          .catchError((_) {});
}

final lyricsBackgroundRunnerProvider = Provider<LyricsBackgroundRunner>(
  LyricsBackgroundRunner.new,
);
