// 凍結的 Isar schema:只供 Isar → drift 一次性匯入讀取舊資料,欄位不可再更動
// (對應的 *.isar.dart 是 isar_community_generator 3.3.2 產生的 *.g.dart 改名而來,
// generator 已移除;不叫 .g.dart 是避免被 build_runner 當成自己的產物清掉)。
import 'package:isar_community/isar.dart';

part 'track_fingerprint_entity.isar.dart';

/// 一個本機音訊檔的內容指紋快取(路徑 -> hash)。
///
/// 掃描音樂庫時,檔案大小與 mtime 未變就直接沿用 [hash],
/// 避免每次掃描都重讀檔案內容(TrackFingerprintService,已移除)。
/// 已由 TrackEntity.trackId 取代(指紋機制已移除),只保留給 TrackEntityMigration 讀取舊資料。
/// schema 仍須留在 openIsar() 的清單內(見 isar_service.dart)。
@collection
class TrackFingerprintEntity {
  Id id = Isar.autoIncrement;

  /// 檔案絕對路徑。唯一索引 replace:同路徑重算直接覆蓋。
  @Index(unique: true, replace: true)
  late String path;

  late int sizeBytes;

  /// 檔案最後修改時間(epoch ms);與 [sizeBytes] 一起判斷快取是否仍有效。
  late int modifiedMs;

  /// 內容指紋(即 track id):sha1(檔案大小 + 頭 64KB + 尾 64KB)的 hex。
  late String hash;
}
