// 凍結的 Isar schema:只供 Isar → drift 一次性匯入讀取舊資料,欄位不可再更動
// (對應的 *.isar.dart 是 isar_community_generator 3.3.2 產生的 *.g.dart 改名而來,
// generator 已移除;不叫 .g.dart 是避免被 build_runner 當成自己的產物清掉)。
import 'package:isar_community/isar.dart';

part 'daily_track_stat_entity.isar.dart';

/// 每日 × 每首歌的聆聽記錄（一天一首歌一筆），統計的唯一儲存來源。
///
/// 不存任何總和——累計總量、排行、每日總量皆由讀取時聚合導出。
/// 日期取裝置本地時區。
@collection
class DailyTrackStatEntity {
  Id id = Isar.autoIncrement;

  /// 本地日期，格式 `yyyy-MM-dd`（字串排序即時間排序）。
  ///
  /// 與 [trackId] 組成一天一曲一筆,由 StatisticsController 寫入時沿用既有
  /// 那筆的 id 保證(刻意不設 unique,見 plans/38)。
  @Index(composite: [CompositeIndex('trackId')])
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
