import 'package:drift/drift.dart';
import 'package:seek_player/core/storage/app_database_converters.dart';
import 'package:seek_player/features/bookmarks/models/bookmark_entity.dart';
import 'package:seek_player/features/lyrics/models/lyrics_entity.dart';
import 'package:seek_player/features/music_list/models/track_entity.dart';
import 'package:seek_player/features/playlists/models/playlist_entity.dart';
import 'package:seek_player/features/profile/statistics/models/daily_track_stat_entity.dart';
import 'package:seek_player/features/profile/statistics/models/period_stat_entity.dart';

// 資料表定義。各表讀出來的資料列就是 feature 下的 entity 類別
// (`@UseRowClass`);寫入用的 companion 由 entity_companions.dart 轉換。
//
// 改欄位 / 加表時要調高 AppDatabase.schemaVersion 並補 migration。

/// [TrackEntity]:一個實體音訊檔一筆,path 唯一。
@UseRowClass(TrackEntity, constructor: 'fromRow')
@TableIndex(name: 'tracks_track_id', columns: {#trackId})
class Tracks extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get path => text().unique()();
  TextColumn get trackId => text()();
  IntColumn get sizeBytes => integer()();
  IntColumn get modifiedMs => integer()();
  TextColumn get title => text().nullable()();
  TextColumn get artist => text().nullable()();
  TextColumn get album => text().nullable()();
  IntColumn get albumId => integer().nullable()();
  IntColumn get durationMs => integer().nullable()();
  TextColumn get coverImagePath => text().nullable()();
  IntColumn get coverColorValue => integer().nullable()();
  TextColumn get lyricsSha256 => text().nullable()();
  IntColumn get addedAt => integer().map(const EpochMicrosConverter())();
  IntColumn get updatedAt => integer().map(const EpochMicrosConverter())();
}

/// [LyricsEntity]:一首(trackId)一筆。
@UseRowClass(LyricsEntity, constructor: 'fromRow')
class TrackLyrics extends Table {
  @override
  String get tableName => 'lyrics';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get trackId => text().unique()();
  TextColumn get title => text()();
  IntColumn get format => intEnum<LyricsFormat>()();
  IntColumn get source => intEnum<LyricsSource>()();
  IntColumn get kind => intEnum<LyricsKind>()();
  TextColumn get content => text()();
  TextColumn get jobId => text().nullable()();
  IntColumn get addedAt => integer().map(const EpochMicrosConverter())();
}

/// [PlaylistEntity]。曲目清單與最近播放紀錄以 JSON 文字存在同一列:
/// 清單一律整份讀出、改完整份寫回,不需要逐筆查詢。
///
/// id 可由寫入端指定(自建清單取最大值 + 1、系統清單用負數保留 id)。
@UseRowClass(PlaylistEntity, constructor: 'fromRow')
class Playlists extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get trackIds => text().map(const StringListConverter())();
  IntColumn get createdAt => integer().map(const EpochMicrosConverter())();
  BoolColumn get isFavorites => boolean()();
  BoolColumn get isRecentlyPlayed => boolean()();
  TextColumn get recentlyPlayed =>
      text().map(const RecentlyPlayedListConverter())();
  IntColumn get lastPlayedAt =>
      integer().nullable().map(const EpochMicrosConverter())();
  TextColumn get sortField => text().nullable()();
  BoolColumn get sortDescending => boolean().nullable()();
}

/// [BookmarkEntity]。uuid 刻意不設 unique(見 [BookmarkEntity.uuid])。
@UseRowClass(BookmarkEntity, constructor: 'fromRow')
@TableIndex(name: 'bookmarks_uuid', columns: {#uuid})
@TableIndex(name: 'bookmarks_track_id', columns: {#trackId})
class Bookmarks extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get uuid => text()();
  TextColumn get trackId => text()();
  TextColumn get title => text()();
  IntColumn get positionMs => integer()();
  TextColumn get note => text().nullable()();
  IntColumn get createdAt => integer().map(const EpochMicrosConverter())();
}

/// [DailyTrackStatEntity]:一天一曲一筆。
@UseRowClass(DailyTrackStatEntity, constructor: 'fromRow')
class DailyTrackStats extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get day => text()();
  TextColumn get trackId => text()();
  TextColumn get title => text()();
  IntColumn get playCount => integer()();
  IntColumn get listenMs => integer()();

  @override
  List<Set<Column>> get uniqueKeys => [
    {day, trackId},
  ];
}

/// [PeriodStatEntity]:一個月一筆。
@UseRowClass(PeriodStatEntity, constructor: 'fromRow')
class PeriodStats extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get period => text().unique()();
  IntColumn get playCount => integer()();
  IntColumn get listenMs => integer()();
}

/// 舊版自訂封面(以舊 sha1 trackId 關聯)。已由 [TrackEntity.coverImagePath]
/// 取代,只留給 TrackEntityMigration 讀取;遷移完成後清空。
class LegacyTrackCovers extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get trackId => text()();
  TextColumn get imagePath => text()();
  IntColumn get colorValue => integer().nullable()();
}

/// 舊版內容指紋快取(path → sha1 hash,即舊 trackId)。已由
/// [TrackEntity.trackId] 取代,只留給 TrackEntityMigration 讀取;遷移完成後清空。
class LegacyTrackFingerprints extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get path => text()();
  TextColumn get hash => text()();
}
