import 'package:seek_player/core/storage/unsaved_id.dart';

/// 一首曲目的歌詞「原始內文」。存原文不存解析結果——編輯(backlog 7)與
/// parser 演進都不被內部模型綁死,顯示時即時 parse(很快)。連結 Google Drive 後由
/// GoogleDriveBackupService 備份至使用者 Drive 的 `lyrics.json`(plan 26;
/// 推翻 v1「純本機不同步」決策,換機不再遺失歌詞)。
class LyricsEntity {
  LyricsEntity();

  /// drift 讀出資料列時使用(見 AppDatabase 的 `@UseRowClass`)。
  LyricsEntity.fromRow({
    required this.id,
    required this.trackId,
    required this.title,
    required this.format,
    required this.source,
    required this.kind,
    required this.content,
    required this.jobId,
    required this.addedAt,
  });

  int id = unsavedId;

  /// 曲目身份 trackId(= TrackEntity.trackId,音檔全檔 SHA-256)。一首一筆
  /// (資料表上是唯一索引),LyricsRepository 寫入時同 trackId 直接覆蓋。
  ///
  /// 升級前的舊資料這裡是 sha1 內容指紋,由 TrackEntityMigration 改寫成
  /// SHA-256(見 plans/38)。
  late String trackId;

  /// 匯入當下的曲名,留作跨機 / 重掃後對齊的線索(v1 不做 title fallback 配對)。
  late String title;

  /// 內文格式,顯示時據此選 parser。
  late LyricsFormat format;

  /// 歌詞來源(v1 僅 manual;online / generated 留給後續計畫複用本 entity)。
  late LyricsSource source;

  /// 這份歌詞是哪一種後端 AI 任務的結果(產生 / 對時),值沿用任務文件
  /// (`user/{uid}/lyrics/{jobId}`)上後端寫的 `kind`。兩者的 [source] 都是
  /// generated,靠這個欄位區分;不是 AI 任務結果(手動 / 線上)或加入本欄位
  /// 之前的舊資料為 [LyricsKind.unknown]。
  LyricsKind kind = LyricsKind.unknown;

  /// 歌詞原文(解析的唯一依據;編輯計畫直接改這裡)。
  ///
  /// 可能為空字串:送出「AI 產生」任務時先建一筆空內容的 entity 記 [jobId]。
  /// 「有沒有歌詞」一律以 content 是否為空判斷,不以 entity 是否存在判斷。
  late String content;

  /// 最近一次送出、尚未收尾的後端歌詞任務 id(`user/{uid}/lyrics/{jobId}`);
  /// 任務結束(成功 / 失敗 / 取消)後清為 null。
  String? jobId;

  late DateTime addedAt;
}

/// 外部歌詞檔格式。順序影響資料庫內的儲存值(存 index),新增請往後加,勿插入或重排。
enum LyricsFormat { lrc, srt, vtt, txt }

/// 歌詞來源。順序同上,勿重排。
enum LyricsSource { manual, online, generated }

/// AI 任務種類,名稱與後端任務文件的 `kind` 值一致(generate / align)。
/// 順序同上,勿重排;unknown 必須維持第一個(ordinal 0 是舊資料讀出來的預設值)。
enum LyricsKind { unknown, generate, align }
