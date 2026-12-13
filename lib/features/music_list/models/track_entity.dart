import 'package:seek_player/core/storage/unsaved_id.dart';

/// 一個實體音訊檔一筆,以 [path] 為唯一鍵;曲目身份是 [trackId]。
///
/// [trackId] = 音檔全檔內容 SHA-256:歌詞、統計、播放清單、雲端同步、AI 歌詞
/// 任務都以它關聯。內容相同的多個檔案共用同一個 trackId(各自一筆 entity)。
/// [id] 只是資料表主鍵,不對外使用、不存進任何關聯欄位。
///
/// 寫入一律走 TrackRepository:同 path 已存在時讀出舊的那筆、在上面改欄位
/// 再寫回(保留原 id、[addedAt]、封面等沒帶到的欄位)。
class TrackEntity {
  TrackEntity();

  /// drift 讀出資料列時使用(見 AppDatabase 的 `@UseRowClass`)。
  TrackEntity.fromRow({
    required this.id,
    required this.path,
    required this.trackId,
    required this.sizeBytes,
    required this.modifiedMs,
    required this.title,
    required this.artist,
    required this.album,
    required this.albumId,
    required this.durationMs,
    required this.coverImagePath,
    required this.coverColorValue,
    required this.lyricsSha256,
    required this.addedAt,
    required this.updatedAt,
  });

  int id = unsavedId;

  /// 實際讀檔用的路徑(MediaStore `_data` 絕對路徑);實體檔案的唯一鍵。
  late String path;

  /// 曲目身份:音檔全檔內容 SHA-256(64 碼小寫 hex),與後端同一個定義。
  /// 掃描時算好才寫入;[path] / [sizeBytes] / [modifiedMs] 變動時重算。
  late String trackId;

  /// metadata 快取失效判斷:兩者皆未變就不重讀 metadata。
  late int sizeBytes;
  late int modifiedMs;

  String? title;
  String? artist;
  String? album;

  /// Android MediaStore 專輯 id(通知列專輯封面用)。
  int? albumId;

  int? durationMs;

  /// 自訂封面圖檔路徑(app `covers/` 目錄內);null 表示沒有自訂封面。
  String? coverImagePath;

  /// 自訂封面主色(ARGB),播放頁漸層用;null 表示尚未計算。
  int? coverColorValue;

  /// 最近一次送對時的歌詞 SHA-256(見 `lyricsLinesSha256`),隨任務當
  /// `lyricsSha256` 給後端:歌詞改過就是不同任務,不沿用舊的對時結果。
  String? lyricsSha256;

  /// 第一次建立時設定,之後不再改變。
  late DateTime addedAt;

  /// 任一欄位變動時更新。
  late DateTime updatedAt;
}
