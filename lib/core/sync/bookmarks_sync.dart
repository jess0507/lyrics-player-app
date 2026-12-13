import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:seek_player/core/backup/backup_state_store.dart';
import 'package:seek_player/features/bookmarks/models/bookmark_entity.dart';
import 'package:seek_player/features/bookmarks/services/bookmark_repository.dart';
import 'package:seek_player/features/music_list/services/track_repository.dart';

/// 書籤與 `user/{uid}/bookmark/{uuid}` 子集合(一個書籤一份文件)的推送與
/// 還原(SyncService 調度)。doc id 是書籤的 uuid(見 BookmarkEntity.uuid),
/// 跨裝置一致;本機列 id 不上雲。完整快照語意(last-write-wins)。
class BookmarksSync {
  BookmarksSync(this._ref);

  final Ref _ref;

  /// 書籤的子集合名稱。
  static const collectionName = 'bookmark';

  BackupStateStore get _store => _ref.read(backupStateStoreProvider);

  BookmarkRepository get _repo => _ref.read(bookmarkRepositoryProvider);

  /// 一次性補記,讓下一個同步班次把存量書籤推上雲端(SyncService 的
  /// _shouldPush:本機 bookmarkModifiedAt 為 null 時不會觸發推送)。
  Future<void> markExistingPending() async {
    if (_store.bookmarkModifiedAt != null) return;
    if ((await _repo.getAll()).isEmpty) return;
    debugPrint('[Sync] 補記存量書籤為待推送');
    _store.markBookmarkModified();
  }

  /// 本機是否有書籤。
  Future<bool> hasLocalData() async => (await _repo.getAll()).isNotEmpty;

  /// 雲端 `bookmark` 子集合是否非空。
  Future<bool> hasRemoteData(
    DocumentReference<Map<String, dynamic>> userDoc,
  ) async =>
      (await userDoc.collection(collectionName).limit(1).get()).docs.isNotEmpty;

  /// 書籤全量推送 [userDoc] 的 `bookmark` 子集合:先刪本機沒有的雲端文件,
  /// 再整批重寫本機所有書籤。
  Future<void> push(DocumentReference<Map<String, dynamic>> userDoc) async {
    // 沒有 uuid 的不該存在(啟動時已補),保險起見不拿空字串當 doc id。
    final local = [
      for (final b in await _repo.getAll())
        if (b.uuid.isNotEmpty) b,
    ];
    final col = userDoc.collection(collectionName);
    final cloudIds = (await col.get()).docs.map((d) => d.id).toSet();

    // WriteBatch 上限 500 個操作,分批送出。
    final firestore = userDoc.firestore;
    var batch = firestore.batch();
    var pendingOps = 0;
    Future<void> addOp(void Function(WriteBatch b) op) async {
      op(batch);
      if (++pendingOps < 400) return;
      await batch.commit();
      batch = firestore.batch();
      pendingOps = 0;
    }

    final stale = cloudIds.difference({for (final b in local) b.uuid});
    for (final id in stale) {
      await addOp((b) => b.delete(col.doc(id)));
    }
    for (final e in local) {
      await addOp(
        (b) => b.set(col.doc(e.uuid), {
          'trackId': e.trackId,
          'title': e.title,
          'positionMs': e.positionMs,
          'note': e.note,
          'createdAt': e.createdAt.millisecondsSinceEpoch,
          'updatedAt': FieldValue.serverTimestamp(),
        }),
      );
    }
    if (pendingOps > 0) await batch.commit();
    debugPrint('[Sync] 已上傳 ${local.length} 個書籤(刪除雲端 ${stale.length} 個)');
  }

  /// 以 [userDoc] 的 `bookmark` 子集合整份覆寫本機書籤(空集合也覆寫)。
  Future<void> restore(DocumentReference<Map<String, dynamic>> userDoc) async {
    await _repo.restoreFromRemote(await _fetchRemote(userDoc));
  }

  /// 把雲端書籤併進本機(結果寫回本機,不推送),規則見 [mergeBookmarks]。
  Future<void> merge(DocumentReference<Map<String, dynamic>> userDoc) async {
    final remote = await _fetchRemote(userDoc);
    // 本機在 await 之後才讀,縮小與使用者操作交錯的空檔。
    await _repo.restoreFromRemote(mergeBookmarks(await _repo.getAll(), remote));
  }

  /// 讀雲端 `bookmark` 子集合。找不到 track(本機沒有對應的 TrackEntity
  /// 或檔案已不存在)的書籤濾掉,下次推送自然不帶(與播放清單 / 歌詞一致)。
  Future<List<BookmarkEntity>> _fetchRemote(
    DocumentReference<Map<String, dynamic>> userDoc,
  ) async {
    final snapshot = await userDoc.collection(collectionName).get();
    final bookmarks = decodeBookmarks([
      for (final doc in snapshot.docs) (doc.id, doc.data()),
    ]);
    final available = await _ref
        .read(trackRepositoryProvider)
        .availableTrackIds([for (final b in bookmarks) b.trackId]);
    return [
      for (final b in bookmarks)
        if (available.contains(b.trackId)) b,
    ];
  }
}

final bookmarksSyncProvider = Provider<BookmarksSync>(
  (ref) => BookmarksSync(ref),
);

/// 書籤合併(登入同步、本機與雲端都有資料時),以 uuid 對齊、以雲端為主:
/// 兩邊都有的用雲端那份,只有本機有的保留。
List<BookmarkEntity> mergeBookmarks(
  List<BookmarkEntity> local,
  List<BookmarkEntity> remote,
) {
  final byUuid = {for (final b in local) b.uuid: b};
  for (final r in remote) {
    byUuid[r.uuid] = r;
  }
  return byUuid.values.toList();
}

/// 雲端 `bookmark` 文件(doc id 即 uuid,與其內容)-> 書籤實體的解碼,
/// 容錯:缺欄位給預設值、沒有 `trackId` 的文件跳過。本機列 id 留給本機寫入時
/// 重新編號。
List<BookmarkEntity> decodeBookmarks(
  List<(String, Map<String, dynamic>)> docs,
) => [
  for (final (uuid, data) in docs)
    if (uuid.isNotEmpty)
      if (data['trackId'] case final String trackId when trackId.isNotEmpty)
        BookmarkEntity()
          ..uuid = uuid
          ..trackId = trackId
          ..title = (data['title'] as String?) ?? ''
          ..positionMs = (data['positionMs'] as num? ?? 0).toInt()
          ..note = data['note'] as String?
          ..createdAt = DateTime.fromMillisecondsSinceEpoch(
            (data['createdAt'] as num? ?? 0).toInt(),
          ),
];
