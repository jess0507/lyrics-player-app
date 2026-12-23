import 'package:flutter/foundation.dart' show debugPrint;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:seek_player/features/lyrics/background/lyrics_background_protocol.dart';
import 'package:seek_player/features/lyrics/background/lyrics_background_runner.dart';
import 'package:seek_player/features/lyrics/background/lyrics_l10n_resolver.dart';
import 'package:seek_player/features/lyrics/providers/lyrics_pending_sync_store.dart';
import 'package:seek_player/features/lyrics/services/lyrics_job_id.dart';
import 'package:seek_player/features/lyrics/services/lyrics_repository.dart';
import 'package:seek_player/features/lyrics/auto_align/lyrics_auto_align_service.dart';

/// 對時整體狀態。
enum LyricsAutoAlignStatus { idle, running, success, failure, cancelled }

/// 某曲對時的當前狀態:執行中帶 [step],失敗帶 [error]。
class LyricsAutoAlignState {
  const LyricsAutoAlignState({
    this.status = LyricsAutoAlignStatus.idle,
    this.step,
    this.error,
    this.activeTitle,
  });

  final LyricsAutoAlignStatus status;
  final LyricsAutoAlignStep? step;
  final LyricsAutoAlignError? error;

  /// [error] 為 [LyricsAutoAlignError.busy] 且是後端回報「別首歌正在處理中」
  /// 時,該曲的曲名,供訊息顯示;其餘情況為 null。
  final String? activeTitle;

  bool get isRunning => status == LyricsAutoAlignStatus.running;
}

/// 以 trackId 為 key 的對時控制器:驅動 [LyricsAutoAlignService] 並把階段 /
/// 結果寫成 [LyricsAutoAlignState],供進度對話框與選單即時反映。
///
/// 交由 [LyricsBackgroundRunner](Android 前景服務 + 背景 isolate)執行,
/// app 從最近工作列滑掉也繼續。
class LyricsAutoAlignController
    extends FamilyNotifier<LyricsAutoAlignState, String> {
  @override
  LyricsAutoAlignState build(String arg) => const LyricsAutoAlignState();

  /// 執行對時;成功回 true。已在執行中則忽略並回 false。
  /// [engine] 指定後端對齊引擎(aeneas / WhisperX)。
  Future<bool> run({
    required String title,
    required String language,
    required LyricsAlignEngine engine,
  }) async {
    if (state.isRunning) return false;
    state = const LyricsAutoAlignState(
      status: LyricsAutoAlignStatus.running,
      step: LyricsAutoAlignStep.compressing,
    );
    // 送出前先在 main isolate 記到本地待同步清單:LyricsPendingSyncService
    // (常駐 main isolate)能立刻開始監聽 Firestore 狀態;app 中途被滑掉時
    // 由前景服務的背景 isolate 等到終態收尾,這筆紀錄是兩邊共用的依據。
    debugPrint('[LyricsAutoAlignController] trackId:$arg, 加入 pendingSyncStore');
    // 每次送出都產生新的 jobId 作為後端任務文件 id,記在 LyricsEntity 與
    // 待同步清單(LyricsPendingSyncService 依它監聽)。
    final jobId = newLyricsJobId();
    await ref
        .read(lyricsRepositoryProvider)
        .beginJob(arg, jobId: jobId, title: title);
    await ref
        .read(lyricsPendingSyncStoreProvider.notifier)
        .add(
          arg,
          LyricsPendingSyncJob(
            jobId: jobId,
            mode: LyricsBackgroundMode.align,
            title: title,
          ),
        );
    final success = await _runInBackground(
      jobId: jobId,
      title: title,
      language: language,
      engine: engine,
    );
    if (!success) {
      // 沒有真的送出背景工作(取消 / busy / 過程中失敗),沒有任何後端 job
      // 可等,清掉剛剛預先加的紀錄,避免白等一個不存在的工作。
      debugPrint(
        '[LyricsAutoAlignController] trackId:$arg, 未成功送出,移除 pendingSyncStore',
      );
      await ref.read(lyricsPendingSyncStoreProvider.notifier).remove(arg);
      await ref.read(lyricsRepositoryProvider).clearJob(arg);
    }
    return success;
  }

  /// 走 Android 前景服務。通知文字在此以當前語系解析好隨請求帶出,
  /// 背景 isolate 不需存取 l10n。
  Future<bool> _runInBackground({
    required String jobId,
    required String title,
    required String language,
    required LyricsAlignEngine engine,
  }) async {
    final l10n = resolveLyricsL10n(ref);
    final result = await ref
        .read(lyricsBackgroundRunnerProvider)
        .run(
          LyricsBackgroundRequest(
            mode: LyricsBackgroundMode.align,
            trackId: arg,
            jobId: jobId,
            title: title,
            language: language,
            engineName: engine.wireName,
            stepLabels: {
              LyricsAutoAlignStep.compressing.name:
                  l10n.lyrics_auto_align_compressing,
              LyricsAutoAlignStep.uploading.name:
                  l10n.lyrics_auto_align_uploading,
              LyricsAutoAlignStep.aligning.name:
                  l10n.lyrics_auto_align_aligning,
            },
            cancelLabel: l10n.common_cancel,
            // 送出請求的成功 / 失敗,與後端真正做完的成功 / 失敗各有文案:
            // 服務送出後會留著等到終態才發最終結果通知。
            submittedLabel: l10n.lyrics_auto_align_request_success,
            requestFailedLabel: l10n.lyrics_auto_align_request_failed,
            doneLabel: l10n.lyrics_auto_align_success,
            failedLabel: l10n.lyrics_auto_align_failed,
          ),
          onStep: (stepName) {
            final step = LyricsAutoAlignStep.values.asNameMap()[stepName];
            if (step != null) {
              state = LyricsAutoAlignState(
                status: LyricsAutoAlignStatus.running,
                step: step,
              );
            }
          },
        );
    switch (result.status) {
      case LyricsBackgroundStatus.success:
        state = const LyricsAutoAlignState(
          status: LyricsAutoAlignStatus.success,
        );
        return true;
      case LyricsBackgroundStatus.cancelled:
        state = const LyricsAutoAlignState(
          status: LyricsAutoAlignStatus.cancelled,
        );
        return false;
      case LyricsBackgroundStatus.busy:
        state = const LyricsAutoAlignState(
          status: LyricsAutoAlignStatus.failure,
          error: LyricsAutoAlignError.busy,
        );
        return false;
      case LyricsBackgroundStatus.error:
        state = LyricsAutoAlignState(
          status: LyricsAutoAlignStatus.failure,
          error:
              LyricsAutoAlignError.values.asNameMap()[result.errorName] ??
              LyricsAutoAlignError.unknown,
          activeTitle: result.activeTitle,
        );
        return false;
    }
  }
}

final lyricsAutoAlignControllerProvider =
    NotifierProvider.family<
      LyricsAutoAlignController,
      LyricsAutoAlignState,
      String
    >(LyricsAutoAlignController.new);
