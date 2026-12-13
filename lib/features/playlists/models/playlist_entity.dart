import 'package:seek_player/core/storage/unsaved_id.dart';
import 'package:seek_player/features/tools/models/track_sort.dart';

/// 一個使用者播放清單。曲目以 trackId(音檔全檔 SHA-256)的有序清單保存;
/// 顯示時再回 music library 解析成 [Track]。
/// 隨 Google Drive 備份連結備份至使用者的 Drive `playlists.json`(見 GoogleDriveBackupService)。
class PlaylistEntity {
  PlaylistEntity();

  /// drift 讀出資料列時使用(見 AppDatabase 的 `@UseRowClass`)。
  PlaylistEntity.fromRow({
    required this.id,
    required this.name,
    required this.trackIds,
    required this.createdAt,
    required this.isFavorites,
    required this.isRecentlyPlayed,
    required this.recentlyPlayed,
    required this.lastPlayedAt,
    required this.sortField,
    required this.sortDescending,
  });

  int id = unsavedId;

  /// 清單名稱。「我的最愛」此欄僅作 fallback,UI 以 [isFavorites] 顯示在地化名稱。
  late String name;

  /// 有序的 trackId 清單(即播放順序);重複加入同曲不重覆附加。
  /// 升級前的舊資料為 sha1 內容指紋,由 TrackEntityMigration 改寫(見 plans/38)。
  List<String> trackIds = [];

  late DateTime createdAt;

  /// 預設「我的最愛」清單:每裝置唯一、不可刪除 / 改名,永遠排在最前。
  bool isFavorites = false;

  /// 預設「最近播放」清單:每裝置唯一、不可編輯,由播放行為自動維護
  /// (見 [PlaylistRepository.recordRecentlyPlayed]),僅能整份清除。
  /// 曲目與播放時間記在 [recentlyPlayed],[trackIds] 此清單不使用。
  bool isRecentlyPlayed = false;

  /// 「最近播放」清單專用:依播放時間新到舊排序,同曲重播會移到最前面。
  List<RecentlyPlayedEntry> recentlyPlayed = [];

  /// 最近一次從這個清單播放曲目的時間(播放清單列表「最近播放」排序用);
  /// null 為還沒從這個清單播放過。
  DateTime? lastPlayedAt;

  /// 詳細頁上次套用的排序欄位(`TrackSortField.name`);null 為沒有紀錄,
  /// 依清單順序。「最近播放」不使用。
  String? sortField;

  /// 詳細頁上次套用的排序方向;null 時沿用預設方向。
  bool? sortDescending;

  /// 詳細頁要套用的排序:有紀錄用紀錄,否則依清單順序。紀錄的欄位不在
  /// 播放清單的排序選項內時也回清單順序。
  TrackSort get sort {
    const fallback = TrackSort(field: TrackSortField.custom);
    final stored = TrackSort.fromStored(
      sortField,
      sortDescending,
      fallback: fallback,
      allowCustom: true,
    );
    return TrackSortField.forPlaylist.contains(stored.field)
        ? stored
        : fallback;
  }
}

/// 以保留 id 辨識的系統清單。id 寫死、所有裝置一致,跨裝置同步以 id
/// 對齊時自然是同一份;一律取負數,與自建清單(正數,見
/// [PlaylistRepository.create])不交集。
///
/// 從 -1 開始往下編,只增不改:已出貨的數字永遠代表同一份清單,
/// 就算清單日後移除也不回收給別的清單用。
abstract final class SystemPlaylistIds {
  /// 「有歌詞」清單。
  static const withLyrics = -1;

  /// 「書籤」清單。
  static const bookmarks = -2;
}

/// 系統清單的辨識(不是資料表欄位)。
extension PlaylistEntitySystem on PlaylistEntity {
  /// 預設「有歌詞」清單:以保留 id 辨識,不可刪除 / 改名。
  bool get isWithLyrics => id == SystemPlaylistIds.withLyrics;

  /// 預設「書籤」清單:以保留 id 辨識,不可刪除 / 改名。內容是書籤
  /// (同一首曲目可有多個),不存在 trackIds。
  bool get isBookmarks => id == SystemPlaylistIds.bookmarks;

  /// 是否為系統清單(我的最愛 / 最近播放 / 有歌詞 / 書籤):不可刪除 / 改名。
  bool get isSystem =>
      isFavorites || isRecentlyPlayed || isWithLyrics || isBookmarks;
}

/// 「最近播放」單筆紀錄:曲目與播放當下時間。
class RecentlyPlayedEntry {
  /// 曲目身份 trackId(音檔全檔 SHA-256)。
  late String trackId;

  late DateTime playedAt;
}
