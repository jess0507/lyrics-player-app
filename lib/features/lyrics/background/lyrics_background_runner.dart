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
import 'package:seek_player/features/lyrics/providers/lyrics_pending_sync_store.dart';
import 'package:seek_player/features/lyrics/services/lyrics_repository.dart';

/// [LyricsBackgroundRunner.run] 的結果。success 代表**請求已送出**
/// (後端排進佇列),不是歌詞已經做完;做完與否由服務留著等到終態再收尾。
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

  /// 前景服務是否已成功啟動(之前只是佔位,native 端還沒有服務)。
  var started = false;

  /// 服務沒送出結束事件就消失時的安全網。
  Timer? watchdog;
}

/// main isolate 端的背景歌詞任務入口:
/// - [run] 啟動 LyricsBackgroundService(Android 前景服務)並等到**請求送出**
///   (或送出前失敗 / 取消)就返回,進度經 onStep 回抛給 controller。
///   服務本身不在這時收掉:它留著等後端終態、寫回歌詞並發通知,期間
///   `lyricsBackgroundRunningProvider` 維持 true,直到收到結束事件。
/// - 常駐監聽背景 isolate 的事件 port;即使發起任務的 app instance 已被
///   滑掉、之後重新開啟,結束事件仍會刷新歌詞、同步待同步清單並補記
///   同步 flag(背景 isolate 寫的 SharedPreferences 不會反映到 main
///   isolate 的快取,故這裡再做一次,下次回前景 Drive 備份才會推)。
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

  /// 整個任務(本機 pipeline + 等後端結果)的上限,比服務端的自停稍寬。
  static const _watchdogTimeout = Duration(minutes: 35);

  /// 啟動背景任務,等到請求送出(或送出前失敗 / 取消)。已有任務在跑
  /// (含 native 端判定)回 busy。
  Future<LyricsBackgroundResult> run(
    LyricsBackgroundRequest request, {
    void Function(String stepName)? onStep,
  }) async {
    final previous = _active;
    if (previous != null) {
      // 上一件的服務若已不在(被系統回收、沒送出結束事件),放掉殘留的
      // 佔位;還沒啟動完成的(權限請求中)一律視為忙碌。
      if (!previous.started || await _serviceRunning()) {
        return const LyricsBackgroundResult(LyricsBackgroundStatus.busy);
      }
      _finish(null);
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
    task.started = true;
    _setRunning(true);
    // 安全網:服務端另有自停,這裡稍寬,避免服務被系統回收後呼叫端永遠
    // 等不到結果、執行中狀態也一直卡著。
    task.watchdog = Timer(_watchdogTimeout, () {
      if (!identical(_active, task)) return;
      _finish(
        const LyricsBackgroundResult(LyricsBackgroundStatus.error, 'unknown'),
      );
    });
    return task.completer.future;
  }

  void _release(_ActiveTask task) {
    if (identical(_active, task)) _active = null;
  }

  Future<bool> _serviceRunning() => _launcher
      .invokeMethod<bool>('isRunning')
      .then((running) => running == true)
      .catchError((_) => false);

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
    final ended =
        event.type != LyricsBackgroundEventType.step &&
        event.type != LyricsBackgroundEventType.submitted;
    if (ended) {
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
      case LyricsBackgroundEventType.submitted:
        // 請求已送出:讓 run() 的呼叫端先拿到結果,服務繼續等後端終態,
        // 佔位與執行中狀態留到結束事件才放掉。
        final task = _active;
        if (task != null && !task.completer.isCompleted) {
          task.completer.complete(
            const LyricsBackgroundResult(LyricsBackgroundStatus.success),
          );
        }
      case LyricsBackgroundEventType.done:
        // 不論任務是否由本 app instance 發起都要刷新:結果已由背景
        // isolate 寫入資料庫,這裡讓 UI 重讀並標記歌詞待推(回前景時備份)。
        _ref.invalidate(trackLyricsProvider(event.trackId));
        _ref.read(backupStateStoreProvider).markLyricsModified();
        _forgetPending(event.trackId);
        _finish(const LyricsBackgroundResult(LyricsBackgroundStatus.success));
      case LyricsBackgroundEventType.error:
        // 不在此上報 Crashlytics:service 層(compress / upload / callable /
        // 回應解析)已各自上報一次,這裡再報會讓同一次失敗重複兩份。
        // 送出前失敗或後端回報失敗,任務都已結束,待同步紀錄不必再留。
        _forgetPending(event.trackId);
        _finish(
          LyricsBackgroundResult(
            LyricsBackgroundStatus.error,
            event.errorName,
            event.activeTitle,
          ),
        );
      case LyricsBackgroundEventType.cancelled:
        // 通知列的取消在送出後也按得到,這時 run() 早已返回、controller
        // 不會再收尾,由這裡清掉本機的任務記號(app 內取消另有
        // cancelLyricsJob 做同樣的事,重複無害)。
        _forgetPending(event.trackId);
        unawaited(_ref.read(lyricsRepositoryProvider).clearJob(event.trackId));
        _finish(const LyricsBackgroundResult(LyricsBackgroundStatus.cancelled));
      case LyricsBackgroundEventType.finished:
        // 服務等到逾時(待同步紀錄保留,交給 LyricsPendingSyncService
        // 繼續等)或結果已由 main isolate 收尾:只需放掉執行中狀態。
        _finish(const LyricsBackgroundResult(LyricsBackgroundStatus.success));
    }
  }

  /// 把 [trackId] 從待同步清單移除(本 isolate 的狀態與偏好設定;背景
  /// isolate 自己也寫過一次,但不會反映到這邊的快取)。
  void _forgetPending(String trackId) => unawaited(
    _ref.read(lyricsPendingSyncStoreProvider.notifier).remove(trackId),
  );

  /// 任務結束:放掉佔位與執行中狀態。[result] 只在 run() 還沒返回時用得到
  /// (送出前就失敗 / 取消);已因 submitted 返回過的就只是收尾。
  void _finish(LyricsBackgroundResult? result) {
    final task = _active;
    _active = null;
    task?.watchdog?.cancel();
    _setRunning(false);
    if (result != null && task != null && !task.completer.isCompleted) {
      task.completer.complete(result);
    }
  }

  void _setRunning(bool value) =>
      _ref.read(lyricsBackgroundRunningProvider.notifier).set(value);

  /// app 內取消按鈕呼叫:請 native 取消服務中屬於 [trackId] 的任務(效果同
  /// 通知列取消動作)。是不是這首歌由 native 端比對——app 重啟後這邊已經
  /// 不知道服務在跑哪一首,但服務可能還在等後端結果;不相符或服務沒在跑
  /// 就什麼都不做。native 端之後會走 cancel 事件流程(見 [_onEvent])收尾。
  Future<void> cancel(String trackId) => _launcher
      .invokeMethod<void>('cancel', {'trackId': trackId})
      .catchError((_) {});

  /// 發 / 更新最終確認通知(同一個原生通知 id,會取代服務等到逾時留下的
  /// 「已送出請求」那則)。跟前景服務本身無關,走 app 常駐的 launcher
  /// channel——`LyricsPendingSyncService` 比背景 isolate 先看到 Firestore
  /// 轉終態時呼叫。非 Android 無此 channel,
  /// MissingPluginException 靜默略過。
  Future<void> notifyResult({required String title, required String text}) =>
      _launcher
          .invokeMethod<void>('notifyResult', {'title': title, 'text': text})
          .catchError((_) {});
}

final lyricsBackgroundRunnerProvider = Provider<LyricsBackgroundRunner>(
  LyricsBackgroundRunner.new,
);
