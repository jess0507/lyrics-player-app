// 凍結的 Isar schema:只供 Isar → drift 一次性匯入讀取舊資料,欄位不可再更動
// (對應的 *.isar.dart 是 isar_community_generator 3.3.2 產生的 *.g.dart 改名而來,
// generator 已移除;不叫 .g.dart 是避免被 build_runner 當成自己的產物清掉)。
import 'package:isar_community/isar.dart';

part 'bookmark_entity.isar.dart';

/// 一首曲目上的一個書籤(播放位置)。一首可有多筆。隨帳號同步到 Firestore
/// `user/{uid}/bookmark/{uuid}`(見 BookmarksSync);不進 Google Drive 備份。
@collection
class BookmarkEntity {
  /// 本機列號,各裝置自己編,不跨裝置使用;書籤的身份是 [uuid]。
  Id id = Isar.autoIncrement;

  /// 書籤身份:建立時產生的 UUID v4,跨裝置一致(雲端同步以它當 doc id
  /// 與合併對齊的鍵,不用 [id])。加這個欄位之前的舊書籤讀出來是空字串,啟動時由
  /// [BookmarkRepository.ensureUuids] 補上。
  ///
  /// 刻意不設 unique:舊資料補值前全是空字串,唯一索引會讓升級後開不了庫;
  /// 唯一性由 UUID 本身與寫入端保證。
  @Index(type: IndexType.hash)
  String uuid = '';

  /// 曲目身份 trackId(= TrackEntity.trackId)。
  @Index(type: IndexType.hash)
  late String trackId;

  /// 加入當下的曲名,留作曲目對不回音樂庫時的線索。
  late String title;

  /// 書籤位置(毫秒)。
  late int positionMs;

  /// 使用者填的註記(書籤名稱);沒填為 null。
  String? note;

  late DateTime createdAt;
}
