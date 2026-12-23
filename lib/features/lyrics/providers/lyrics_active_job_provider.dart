import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:seek_player/features/lyrics/providers/lyrics_pending_sync_store.dart';

/// 判斷某 trackId 目前是否有進行中的自動產生/對齊工作,決定 `LyricsView`
/// 要不要顯示處理中畫面([LyricsJobStatusView])。全部依本地記錄判斷,不
/// 讀 Firestore 的即時處理階段:本地待同步清單
/// ([lyricsPendingSyncStoreProvider])裡有這個 trackId 就是 active。
///
/// 清單在啟動前景服務之前就先寫入、收到終態才移除,所以涵蓋整段任務
/// (本機壓縮 / 上傳、等後端處理),跨 app 重啟也不會遺失。不看
/// `lyricsBackgroundRunningProvider`:前景服務會一路留到後端終態,
/// 用它判斷會讓別首歌在這幾分鐘內也顯示成處理中。
final lyricsActiveJobProvider = Provider.family<bool, String>(
  (ref, trackId) =>
      ref.watch(lyricsPendingSyncStoreProvider).containsKey(trackId),
);
