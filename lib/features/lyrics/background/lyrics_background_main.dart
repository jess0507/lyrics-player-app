import 'dart:async';
import 'dart:ui';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:seek_player/core/crash_reporter.dart';
import 'package:seek_player/core/storage/app_database.dart';
import 'package:seek_player/core/storage/app_database_provider.dart';
import 'package:seek_player/core/storage/preferences_service.dart';
import 'package:seek_player/firebase_options.dart';
import 'package:seek_player/features/lyrics/auto_generate/lyrics_auto_generate_service.dart';
import 'package:seek_player/features/lyrics/auto_align/lyrics_auto_align_service.dart';
import 'package:seek_player/features/lyrics/background/lyrics_background_protocol.dart';
import 'package:seek_player/features/lyrics/providers/lyrics_pending_sync_store.dart';
import 'package:seek_player/features/lyrics/services/lyrics_job_result_applier.dart';
import 'package:seek_player/features/lyrics/services/lyrics_job_result_watcher.dart';
import 'package:seek_player/features/lyrics/services/lyrics_repository.dart';

/// 送出請求後最多等後端多久。超過就收掉服務,留一則「已送出請求」的靜音
/// 通知;結果改由下次開 app 時 main isolate 的 `LyricsPendingSyncService`
/// 補回。須小於 LyricsBackgroundService 的 TIMEOUT_MS(native 端安全網)。
const _resultWaitTimeout = Duration(minutes: 20);

/// LyricsBackgroundService(Android 前景服務)專用的 Dart 進入點:
/// 服務建立獨立 FlutterEngine 後執行本函式,在背景 isolate 重建
/// Firebase / 資料庫 / Riverpod 環境並跑歌詞 pipeline,app 從最近工作列
/// 滑掉也不中斷(process 由前景服務保活,main isolate 死掉不影響)。
///
/// 整個任務分兩段,服務到第二段結束才收:
/// 1. 本機 pipeline:壓縮 → 上傳 → 呼叫後端 callable(後端排進佇列就回應)。
/// 2. 等結果:監聽 Firestore 任務文件直到終態(done / failed),把歌詞寫回
///    本機資料庫、移除待同步紀錄,並發最終結果通知(有聲音 / 震動)。
///
/// main isolate 還活著時,它的 `LyricsPendingSyncService` 也在監聽同一份
/// 文件;誰先看到終態誰收尾,另一邊由 [LyricsJobResultApplier] 判定已收尾
/// 而略過,不會重複寫入或通知。
///
/// 與 main isolate 的溝通見 [lyrics_background_protocol.dart] 的說明。
@pragma('vm:entry-point')
Future<void> lyricsBackgroundMain() async {
  WidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel(lyricsBackgroundServiceChannelName);

  final raw = await channel.invokeMethod<String>('getRequest');
  if (raw == null) {
    debugPrint('[LyricsBg] 服務未提供 request,直接停止');
    await channel.invokeMethod<void>('stop');
    return;
  }
  final request = LyricsBackgroundRequest.fromJsonString(raw);
  debugPrint(
    '[LyricsBg] 背景 isolate 啟動 mode=${request.mode.name} '
    'trackId=${request.trackId} title="${request.title}"',
  );

  void emit(
    LyricsBackgroundEventType type, {
    String? stepName,
    String? errorName,
    String? activeTitle,
  }) {
    // main isolate 不在(app 已被滑掉)時送不到,靜默略過;結果已寫入
    // 資料庫與偏好設定,下次開 app 自然讀到。
    IsolateNameServer.lookupPortByName(lyricsBackgroundPortName)?.send(
      LyricsBackgroundEvent(
        type: type,
        mode: request.mode,
        trackId: request.trackId,
        stepName: stepName,
        errorName: errorName,
        activeTitle: activeTitle,
      ).toJsonString(),
    );
  }

  var cancelled = false;
  ProviderContainer? container;
  PreferencesService? prefs;

  // 通知列 / app 內的「取消」:native 端轉呼本 handler。先把本機的任務記號
  // 清掉(main isolate 不在時沒有別人會清),回報後請服務自停;服務
  // onDestroy 會銷毀本 engine,進行中的上傳 / callable / 等待隨之中止。
  // 後端已經在跑的工作不受影響,只是結果不再寫回。
  channel.setMethodCallHandler((call) async {
    if (call.method == 'cancel') {
      debugPrint('[LyricsBg] 收到取消,回報後請服務自停');
      cancelled = true;
      final c = container;
      final p = prefs;
      if (c != null && p != null) {
        await _forgetJob(c, p, request.trackId, clearJob: true);
      }
      emit(LyricsBackgroundEventType.cancelled);
      await channel.invokeMethod<void>('stop');
    }
  });

  // 服務由運行中的 app 啟動,native Firebase 必已初始化;此處是讓
  // 「本 isolate 的 Dart 端」接上既有的 default app。App Check provider
  // 為 process 級單例,main isolate 啟動時已 activate,不需重做。
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (_) {
    // 已初始化(duplicate-app)等情況;pipeline 內的呼叫會自行暴露真正問題。
  }

  // 新 isolate 的 FirebaseAuth 要等第一次 auth state 事件才會載入
  // currentUser;不等的話 pipeline 會把已登入者誤判成未登入。
  try {
    await FirebaseAuth.instance.authStateChanges().first.timeout(
      const Duration(seconds: 10),
    );
  } on TimeoutException {
    // 逾時放行,交由 pipeline 的未登入檢查決定結果。
    debugPrint('[LyricsBg] 等待 auth state 逾時');
  }
  debugPrint('[LyricsBg] auth uid=${FirebaseAuth.instance.currentUser?.uid}');

  final p = prefs = await PreferencesService.create();
  // 本 isolate 自己的一條資料庫連線(與 main isolate 共用同一個檔案,
  // 見 openAppDatabase)。
  final db = await openAppDatabase();
  debugPrint('[LyricsBg] 資料庫已開啟,開始執行 pipeline');
  final c = container = ProviderContainer(
    overrides: [
      preferencesServiceProvider.overrideWithValue(p),
      appDatabaseProvider.overrideWithValue(db),
    ],
  );

  void onStep(String stepName) {
    debugPrint('[LyricsBg] step=$stepName');
    emit(LyricsBackgroundEventType.step, stepName: stepName);
    channel.invokeMethod<void>('updateNotification', {
      'text': request.stepLabels[stepName],
    });
  }

  // 結束時要顯示的結果通知文字;null(取消 / 已由 main isolate 收尾)不發。
  String? resultText;
  // 結果通知是否出聲 / 震動:最終的成功 / 失敗才提醒;等到逾時只留一則
  // 靜音的「已送出請求」。
  var alert = false;

  // 送出請求前失敗的共同收尾:後端沒有工作可等,清掉本機的任務記號
  // (main isolate 還在時 controller 也會清一次,重複無害)。
  Future<void> failBeforeSubmit(String errorName, {String? activeTitle}) async {
    resultText = request.requestFailedLabel;
    alert = true;
    await _forgetJob(c, p, request.trackId, clearJob: true);
    emit(
      LyricsBackgroundEventType.error,
      errorName: errorName,
      activeTitle: activeTitle,
    );
  }

  try {
    // 第一段:本機 pipeline。
    var submitted = false;
    try {
      switch (request.mode) {
        case LyricsBackgroundMode.generate:
          await c
              .read(lyricsAutoGenerateServiceProvider)
              .generate(
                trackId: request.trackId,
                jobId: request.jobId,
                title: request.title,
                onStep: (step) => onStep(step.name),
              );
        case LyricsBackgroundMode.align:
          await c
              .read(lyricsAutoAlignServiceProvider)
              .autoAlign(
                trackId: request.trackId,
                jobId: request.jobId,
                title: request.title,
                language: request.language ?? '',
                engine: LyricsAlignEngine.values.byName(
                  request.engineName ?? LyricsAlignEngine.aeneas.name,
                ),
                onStep: (step) => onStep(step.name),
              );
      }
      submitted = true;
    } on LyricsAutoGenerateException catch (e) {
      debugPrint('[LyricsBg] 失敗(generate): ${e.error.name}');
      await failBeforeSubmit(e.error.name, activeTitle: e.activeTitle);
    } on LyricsAutoAlignException catch (e) {
      debugPrint('[LyricsBg] 失敗(align): ${e.error.name}');
      await failBeforeSubmit(e.error.name, activeTitle: e.activeTitle);
    } catch (e, s) {
      reportError(e, s, reason: '背景歌詞處理：未預期錯誤');
      await failBeforeSubmit('unknown');
    }

    // 第二段:請求已送出,留著等後端的最終結果。
    if (submitted && !cancelled) {
      debugPrint('[LyricsBg] 已送出 trackId=${request.trackId},等待後端結果');
      emit(LyricsBackgroundEventType.submitted);
      unawaited(
        channel.invokeMethod<void>('updateNotification', {
          'text': request.submittedLabel,
        }),
      );
      // 沒等到結果(逾時 / 過程出錯)時留這則靜音通知,待同步紀錄不動,
      // 下次開 app 由 LyricsPendingSyncService 補回。
      resultText = request.submittedLabel;
      try {
        final uid = FirebaseAuth.instance.currentUser?.uid;
        final terminal = uid == null
            ? null
            : await c
                  .read(lyricsJobResultWatcherProvider)
                  .waitForTerminal(
                    uid: uid,
                    jobId: request.jobId,
                    timeout: _resultWaitTimeout,
                  );
        if (cancelled) return;
        if (terminal == null) {
          emit(LyricsBackgroundEventType.finished);
        } else {
          final outcome = await c
              .read(lyricsJobResultApplierProvider)
              .apply(
                trackId: request.trackId,
                jobId: request.jobId,
                phase: terminal.phase,
                data: terminal.data,
                mode: request.mode,
              );
          debugPrint(
            '[LyricsBg] 終態 ${terminal.phase.name} → ${outcome.name} '
            'trackId=${request.trackId}',
          );
          await _forgetJob(c, p, request.trackId, clearJob: false);
          switch (outcome) {
            case LyricsJobOutcome.saved:
              resultText = request.doneLabel;
              alert = true;
              emit(LyricsBackgroundEventType.done);
            case LyricsJobOutcome.failed:
              resultText = request.failedLabel;
              alert = true;
              emit(LyricsBackgroundEventType.error, errorName: 'unknown');
            case LyricsJobOutcome.alreadyHandled:
              // main isolate 已收尾並發過通知(或使用者已取消),靜默結束。
              resultText = null;
              emit(LyricsBackgroundEventType.finished);
          }
        }
      } catch (e, s) {
        reportError(e, s, reason: '背景歌詞處理：等待 / 寫回結果失敗');
        emit(LyricsBackgroundEventType.finished);
      }
    }
  } finally {
    // 取消流程已自行請 stop,engine 隨服務銷毀,不必(也不該)再收一次。
    if (!cancelled) {
      c.dispose();
      await db.close();
      try {
        await channel.invokeMethod<void>('stop', {
          'text': resultText,
          'alert': alert,
        });
      } catch (_) {}
    }
  }
}

/// 把 [trackId] 從本機「進行中」的紀錄移除:待同步清單(SharedPreferences),
/// [clearJob] 為 true 時連同歌詞列上的任務記號(送出前失敗 / 取消;終態已由
/// [LyricsJobResultApplier] 處理過就不必)。
///
/// main isolate 不在(app 已被滑掉)時只有本 isolate 能清,否則下次開 app
/// 會對著一筆早就結束的任務顯示處理中。清單可能被 main isolate 改過,
/// 先 reload 再讀,避免拿啟動當下的舊值覆蓋。
Future<void> _forgetJob(
  ProviderContainer container,
  PreferencesService prefs,
  String trackId, {
  required bool clearJob,
}) async {
  try {
    if (clearJob) {
      await container.read(lyricsRepositoryProvider).clearJob(trackId);
    }
    await prefs.reload();
    container.invalidate(lyricsPendingSyncStoreProvider);
    await container
        .read(lyricsPendingSyncStoreProvider.notifier)
        .remove(trackId);
  } catch (e, s) {
    reportError(e, s, reason: '背景歌詞處理：清除本機任務紀錄失敗');
  }
}
