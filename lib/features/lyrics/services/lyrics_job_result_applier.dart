import 'package:flutter/foundation.dart' show debugPrint;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:seek_player/core/crash_reporter.dart';
import 'package:seek_player/features/lyrics/background/lyrics_background_protocol.dart';
import 'package:seek_player/features/lyrics/models/lyrics_entity.dart';
import 'package:seek_player/features/lyrics/models/lyrics_job_status.dart';
import 'package:seek_player/features/lyrics/services/lyrics_repository.dart';

/// 把後端任務的終態套用到本機資料庫後的結果。
enum LyricsJobOutcome {
  /// 後端 done,歌詞已寫入本機。
  saved,

  /// 後端 failed(或 done 卻沒有內文),本機的任務記號已清掉。
  failed,

  /// 本機已經沒有這筆任務:另一個 isolate 先收尾了,或使用者已取消。
  /// 什麼都沒動,呼叫端也不該再發通知。
  alreadyHandled,
}

/// 把後端歌詞任務(`user/{uid}/lyrics/{jobId}`)的終態寫回本機資料庫。
///
/// 同一個終態可能被兩邊看到:main isolate 的 `LyricsPendingSyncService`
/// 與前景服務的背景 isolate,各自監聽同一份文件。兩邊都呼叫
/// [apply],以本機歌詞列上的 `jobId` 當「還沒人收尾」的記號——
/// `LyricsRepository.beginJob` 送出時寫上,收尾(存歌詞 / `clearJob`)時
/// 清掉。後到的一方看到記號不符就回 [LyricsJobOutcome.alreadyHandled],
/// 不重複寫入、不重複通知。
class LyricsJobResultApplier {
  LyricsJobResultApplier(this._ref);

  final Ref _ref;

  /// [data] 為任務文件內容(done 時已含 content / format / title / kind,
  /// 見後端 `_save_lyrics_snapshot`);[mode] 是後端沒寫 `kind` 時的後備。
  Future<LyricsJobOutcome> apply({
    required String trackId,
    required String jobId,
    required LyricsJobPhase phase,
    required Map<String, dynamic>? data,
    required LyricsBackgroundMode? mode,
  }) async {
    final repository = _ref.read(lyricsRepositoryProvider);
    final current = await repository.findByTrackId(trackId);
    // 舊版紀錄的任務文件 id 就是 trackId,當時歌詞列上沒有 jobId 可比對,
    // 一律照舊處理。
    if (jobId != trackId && current?.jobId != jobId) {
      debugPrint(
        '[LyricsJobResultApplier] trackId:$trackId jobId:$jobId 已收尾,略過',
      );
      return LyricsJobOutcome.alreadyHandled;
    }
    final saved =
        phase == LyricsJobPhase.done &&
        await _save(trackId, data, mode: mode);
    // 失敗:AI 產生的空內容佔位刪掉,對時則只清 jobId、保留原歌詞。
    if (!saved) await repository.clearJob(trackId);
    return saved ? LyricsJobOutcome.saved : LyricsJobOutcome.failed;
  }

  /// 存回本機資料庫,成功回 true。寫回的新歌詞 entity 不帶 jobId。
  ///
  /// 任務種類寫成 [LyricsEntity.kind] 以區分產生 / 對時:以任務文件上後端寫的
  /// `kind` 為準;舊版後端沒有這個欄位時退回 [mode],兩邊都沒有就記為 unknown。
  Future<bool> _save(
    String trackId,
    Map<String, dynamic>? data, {
    required LyricsBackgroundMode? mode,
  }) async {
    final content = data?['content'];
    if (content is! String || content.isEmpty) {
      // 後端回報 done 卻沒有內文:記下形狀以區分權限 / 資料異常。
      reportError(
        StateError('背景歌詞任務回報 done 但沒有 content:trackId=$trackId'),
        StackTrace.current,
        reason: 'LyricsJobResultApplier 快照內容缺失',
      );
      return false;
    }
    final format =
        LyricsFormat.values.asNameMap()[data?['format']] ?? LyricsFormat.lrc;
    final entity = LyricsEntity()
      ..trackId = trackId
      ..title = (data?['title'] as String?) ?? ''
      ..format = format
      ..source = LyricsSource.generated
      ..kind =
          LyricsKind.values.asNameMap()[data?['kind']] ??
          switch (mode) {
            LyricsBackgroundMode.generate => LyricsKind.generate,
            LyricsBackgroundMode.align => LyricsKind.align,
            null => LyricsKind.unknown,
          }
      ..content = content
      ..addedAt = DateTime.now();
    await _ref.read(lyricsRepositoryProvider).save(entity);
    debugPrint(
      '[LyricsJobResultApplier] trackId:$trackId 已寫入歌詞, format:$format',
    );
    return true;
  }
}

final lyricsJobResultApplierProvider = Provider<LyricsJobResultApplier>(
  LyricsJobResultApplier.new,
);
