import 'package:seek_player/core/storage/unsaved_id.dart';

/// 每日 × 每首歌的聆聽記錄（一天一首歌一筆），統計的唯一儲存來源。
///
/// 不存任何總和——累計總量、排行、每日總量皆由讀取時聚合導出。
/// 日期取裝置本地時區。
class DailyTrackStatEntity {
  DailyTrackStatEntity();

  /// drift 讀出資料列時使用(見 AppDatabase 的 `@UseRowClass`)。
  DailyTrackStatEntity.fromRow({
    required this.id,
    required this.day,
    required this.trackId,
    required this.title,
    required this.playCount,
    required this.listenMs,
  });

  int id = unsavedId;

  /// 本地日期，格式 `yyyy-MM-dd`（字串排序即時間排序）。
  ///
  /// 與 [trackId] 組成一天一曲一筆(資料表上是唯一索引)。
  late String day;

  /// 曲目身份 trackId(= TrackEntity.trackId,音檔全檔 SHA-256);[title]
  /// 一併保存,顯示層以 title 聚合,對不到本機曲目的舊紀錄仍能正常統計
  /// (遷移時對不到的舊紀錄保留原本的 sha1 值)。
  late String trackId;

  late String title;

  /// 當日該曲播放次數。
  int playCount = 0;

  /// 當日該曲聆聽時長（毫秒）。
  int listenMs = 0;
}
