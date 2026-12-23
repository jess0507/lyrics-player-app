import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart' show debugPrint;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:seek_player/features/lyrics/models/lyrics_job_status.dart';

/// 後端任務的終態與當下的任務文件內容。
typedef LyricsJobTerminal = ({LyricsJobPhase phase, Map<String, dynamic>? data});

/// 等後端任務文件(`user/{uid}/lyrics/{jobId}`)轉終態,供前景服務的背景
/// isolate 在送出請求後等結果。
///
/// 主要靠 `snapshots()` 即時監聽,後端一寫入終態就收到。另外每隔
/// [_fallbackInterval] 主動向伺服器讀一次當後備:部分機型(實測 vivo)在
/// app 從最近工作列滑掉後會切斷長時間靜默的連線,監聽串流雖然會自動重連,
/// 但萬一卡住不動,還有這條短請求能拿到結果。
class LyricsJobResultWatcher {
  const LyricsJobResultWatcher();

  /// 後備讀取的間隔。
  static const _fallbackInterval = Duration(seconds: 30);

  /// 單次後備讀取的逾時;超過就當這一輪失敗。
  static const _readTimeout = Duration(seconds: 20);

  /// 等到任務轉終態就回傳;超過 [timeout] 仍沒有結果回 null。
  Future<LyricsJobTerminal?> waitForTerminal({
    required String uid,
    required String jobId,
    required Duration timeout,
  }) {
    final doc = FirebaseFirestore.instance
        .collection('user')
        .doc(uid)
        .collection('lyrics')
        .doc(jobId);
    final completer = Completer<LyricsJobTerminal?>();
    void finish(LyricsJobTerminal? terminal) {
      if (!completer.isCompleted) completer.complete(terminal);
    }

    void check(DocumentSnapshot<Map<String, dynamic>> snapshot, String via) {
      final data = snapshot.data();
      final phase = LyricsJobPhase.fromWire(data?['status'] as String?);
      debugPrint('[LyricsJobResultWatcher] jobId:$jobId phase:$phase ($via)');
      if (phase != null && phase.isTerminal) finish((phase: phase, data: data));
    }

    final subscription = doc.snapshots().listen(
      (snapshot) => check(snapshot, 'snapshot'),
      // 監聽出錯(權限 / 串流中止)不結束等待,後備讀取會繼續試。
      onError: (Object e) =>
          debugPrint('[LyricsJobResultWatcher] jobId:$jobId 監聽失敗: $e'),
    );
    final fallback = Timer.periodic(_fallbackInterval, (_) async {
      try {
        final snapshot = await doc
            .get(const GetOptions(source: Source.server))
            .timeout(_readTimeout);
        check(snapshot, 'fallback');
      } catch (e) {
        // 斷網 / 逾時 / 暫時性錯誤:下一輪再試。
        debugPrint('[LyricsJobResultWatcher] jobId:$jobId 後備讀取失敗: $e');
      }
    });
    final deadline = Timer(timeout, () {
      debugPrint('[LyricsJobResultWatcher] jobId:$jobId 等待逾時');
      finish(null);
    });
    return completer.future.whenComplete(() {
      subscription.cancel();
      fallback.cancel();
      deadline.cancel();
    });
  }
}

final lyricsJobResultWatcherProvider = Provider<LyricsJobResultWatcher>(
  (ref) => const LyricsJobResultWatcher(),
);
