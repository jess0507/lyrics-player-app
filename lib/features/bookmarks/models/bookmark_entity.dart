import 'package:seek_player/core/storage/unsaved_id.dart';

/// 一首曲目上的一個書籤(播放位置)。一首可有多筆。隨帳號同步到 Firestore
/// `user/{uid}/bookmark/{uuid}`(見 BookmarksSync);不進 Google Drive 備份。
class BookmarkEntity {
  BookmarkEntity();

  /// drift 讀出資料列時使用(見 AppDatabase 的 `@UseRowClass`)。
  BookmarkEntity.fromRow({
    required this.id,
    required this.uuid,
    required this.trackId,
    required this.title,
    required this.positionMs,
    required this.note,
    required this.createdAt,
  });

  /// 本機列號,各裝置自己編,不跨裝置使用;書籤的身份是 [uuid]。
  int id = unsavedId;

  /// 書籤身份:建立時產生的 UUID v4,跨裝置一致(雲端同步以它當 doc id
  /// 與合併對齊的鍵,不用 [id])。加這個欄位之前的舊書籤讀出來是空字串,啟動時由
  /// [BookmarkRepository.ensureUuids] 補上。
  ///
  /// 刻意不設 unique:舊資料補值前全是空字串;唯一性由 UUID 本身與寫入端保證。
  String uuid = '';

  /// 曲目身份 trackId(= TrackEntity.trackId)。
  late String trackId;

  /// 加入當下的曲名,留作曲目對不回音樂庫時的線索。
  late String title;

  /// 書籤位置(毫秒)。
  late int positionMs;

  /// 使用者填的註記(書籤名稱);沒填為 null。
  String? note;

  late DateTime createdAt;

  Duration get position => Duration(milliseconds: positionMs);
}
