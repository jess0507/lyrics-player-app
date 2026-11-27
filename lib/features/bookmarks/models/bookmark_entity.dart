import 'package:isar_community/isar.dart';

part 'bookmark_entity.g.dart';

/// 一首曲目上的一個書籤(播放位置)。一首可有多筆;v1 只存本機,
/// 不進 Google Drive 備份(見 plans/44)。
@collection
class BookmarkEntity {
  Id id = Isar.autoIncrement;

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

  @ignore
  Duration get position => Duration(milliseconds: positionMs);
}
