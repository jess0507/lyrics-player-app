import 'package:seek_player/features/bookmarks/models/bookmark_entity.dart';
import 'package:seek_player/features/lyrics/models/lyrics_entity.dart';
import 'package:seek_player/features/music_list/models/track.dart';
import 'package:seek_player/features/profile/statistics/models/daily_track_stat_entity.dart';
import 'package:seek_player/features/profile/statistics/services/statistics_service.dart';
import 'package:seek_player/features/playlists/models/playlist_entity.dart';
import 'package:seek_player/features/tools/models/track_file_stat.dart';
import 'package:seek_player/features/tools/models/track_play_stat.dart';

/// 建一首測試曲目。檔案路徑為 `<folder>/<title 小寫>.mp3`。
Track track(
  String id,
  String title, {
  String? artist,
  String folder = '/music',
  int? durationSec,
}) => Track(
  trackId: id,
  uri: 'content://media/$id',
  filePath: '$folder/${title.toLowerCase()}.mp3',
  title: title,
  artist: artist,
  durationMs: durationSec == null ? null : durationSec * 1000,
);

/// 建一個使用者播放清單。
PlaylistEntity playlist(
  int id,
  String name, {
  List<String> trackIds = const [],
  DateTime? createdAt,
  DateTime? lastPlayedAt,
  String? sortField,
  bool? sortDescending,
}) => PlaylistEntity()
  ..id = id
  ..name = name
  ..trackIds = [...trackIds]
  ..createdAt = createdAt ?? DateTime(2026)
  ..lastPlayedAt = lastPlayedAt
  ..sortField = sortField
  ..sortDescending = sortDescending;

/// 系統清單「我的最愛」。
PlaylistEntity favoritesPlaylist({
  int id = 1,
  List<String> trackIds = const [],
}) => playlist(id, 'Favorites', trackIds: trackIds)..isFavorites = true;

/// 系統清單「最近播放」;[played] 為 trackId → 播放時間,依播放時間新到舊存放。
PlaylistEntity recentlyPlayedPlaylist({
  int id = 2,
  Map<String, DateTime> played = const {},
}) {
  final entries = played.entries.toList()
    ..sort((a, b) => b.value.compareTo(a.value));
  return playlist(id, 'Recently Played')
    ..isRecentlyPlayed = true
    ..recentlyPlayed = [
      for (final e in entries)
        RecentlyPlayedEntry()
          ..trackId = e.key
          ..playedAt = e.value,
    ];
}

/// 系統清單「有歌詞」(以保留 id 辨識)。
PlaylistEntity withLyricsPlaylist() =>
    playlist(SystemPlaylistIds.withLyrics, 'With Lyrics');

/// 系統清單「書籤」(以保留 id 辨識)。
PlaylistEntity bookmarksPlaylist() =>
    playlist(SystemPlaylistIds.bookmarks, 'Bookmarks');

/// 建一個書籤:在 [trackId] 的第 [seconds] 秒,[createdAt] 加入。
BookmarkEntity bookmark(
  int id,
  String trackId, {
  required int seconds,
  required DateTime createdAt,
  String? note,
}) => BookmarkEntity()
  ..id = id
  ..uuid = 'uuid-$id'
  ..trackId = trackId
  ..title = trackId
  ..positionMs = seconds * 1000
  ..note = note
  ..createdAt = createdAt;

/// 建一筆有內容的歌詞:[trackId] 的歌詞在 [addedAt] 加入。
LyricsEntity lyrics(String trackId, {required DateTime addedAt}) =>
    LyricsEntity()
      ..trackId = trackId
      ..title = trackId
      ..format = LyricsFormat.lrc
      ..source = LyricsSource.manual
      ..content = '[00:01.00]la la la'
      ..addedAt = addedAt;

/// 建一筆聆聽統計:[trackId] 在今天往前 [daysAgo] 天播了 [plays] 次、聽了
/// [seconds] 秒。統計頁看的是「最近 N 天」,所以日期以今天為基準。
DailyTrackStatEntity dayStat(
  String trackId,
  String title, {
  required int plays,
  required int seconds,
  int daysAgo = 0,
}) {
  final now = DateTime.now();
  return DailyTrackStatEntity()
    ..day = StatisticsController.dayKey(
      DateTime(now.year, now.month, now.day - daysAgo),
    )
    ..trackId = trackId
    ..title = title
    ..playCount = plays
    ..listenMs = seconds * 1000;
}

// ---------------------------------------------------------------------------
// 固定的測試曲庫:5 首、3 個資料夾,標題 / 時長 / 加入時間 / 播放紀錄各不相同,
// 每種排序的結果都分得出來。
//
// | id | 標題    | 歌手 | 時長 | 加入時間 | 播放次數 | 最近播放 |
// | a  | Alpha   | Zed  | 200s | 1/5      | 1        | 3/1      |
// | b  | Bravo   | —    | 100s | 1/3      | 5        | 3/3      |
// | c  | Charlie | Yan  | 300s | 1/4      | 3        | 3/2      |
// | d  | Delta   | —    | —    | 1/1      | 沒播過   | —        |
// | e  | Echo    | Wu   | 250s | 1/2      | 沒播過   | —        |
// ---------------------------------------------------------------------------

final trackAlpha = track(
  'a',
  'Alpha',
  artist: 'Zed',
  folder: '/music/rock',
  durationSec: 200,
);
final trackBravo = track('b', 'Bravo', folder: '/music/rock', durationSec: 100);
final trackCharlie = track(
  'c',
  'Charlie',
  artist: 'Yan',
  folder: '/music/pop',
  durationSec: 300,
);
final trackDelta = track('d', 'Delta', folder: '/music/pop');
final trackEcho = track(
  'e',
  'Echo',
  artist: 'Wu',
  folder: '/music/jazz',
  durationSec: 250,
);

/// 曲庫掃描到的順序(刻意不照任何欄位排)。
final sampleTracks = [
  trackCharlie,
  trackAlpha,
  trackEcho,
  trackBravo,
  trackDelta,
];

/// 各種排序下預期的標題順序。
const titlesByTimeAddedDesc = ['Alpha', 'Charlie', 'Bravo', 'Echo', 'Delta'];
const titlesByNameAsc = ['Alpha', 'Bravo', 'Charlie', 'Delta', 'Echo'];
const titlesByNameDesc = ['Echo', 'Delta', 'Charlie', 'Bravo', 'Alpha'];
const titlesByDurationDesc = ['Charlie', 'Echo', 'Alpha', 'Bravo', 'Delta'];
const titlesByDurationAsc = ['Delta', 'Bravo', 'Alpha', 'Echo', 'Charlie'];

/// 沒播過的(Echo、Delta)排最後,彼此維持掃描順序。
const titlesByPlayCountDesc = ['Bravo', 'Charlie', 'Alpha', 'Echo', 'Delta'];
const titlesByLastPlayedDesc = ['Bravo', 'Charlie', 'Alpha', 'Echo', 'Delta'];

/// 檔案 stat(`filePath → stat`);修改時間即「加入時間」。
final sampleFileStats = <String, TrackFileStat>{
  trackAlpha.filePath: TrackFileStat(
    sizeBytes: 1,
    modified: DateTime(2026, 1, 5),
  ),
  trackCharlie.filePath: TrackFileStat(
    sizeBytes: 1,
    modified: DateTime(2026, 1, 4),
  ),
  trackBravo.filePath: TrackFileStat(
    sizeBytes: 1,
    modified: DateTime(2026, 1, 3),
  ),
  trackEcho.filePath: TrackFileStat(
    sizeBytes: 1,
    modified: DateTime(2026, 1, 2),
  ),
  trackDelta.filePath: TrackFileStat(
    sizeBytes: 1,
    modified: DateTime(2026, 1, 1),
  ),
};

/// 播放紀錄(`trackId → 紀錄`);沒播過的曲目不在裡面。
final samplePlayStats = <String, TrackPlayStat>{
  'a': TrackPlayStat(playCount: 1, lastPlayed: DateTime(2026, 3, 1)),
  'b': TrackPlayStat(playCount: 5, lastPlayed: DateTime(2026, 3, 3)),
  'c': TrackPlayStat(playCount: 3, lastPlayed: DateTime(2026, 3, 2)),
};

/// 曲庫的資料夾路徑:rock(Alpha、Bravo)、pop(Charlie、Delta)、jazz(Echo)。
const rockFolder = '/music/rock';
const popFolder = '/music/pop';
const jazzFolder = '/music/jazz';

/// 測試清單的 id。
const favoritesId = 1;
const recentlyPlayedId = 2;
const roadTripId = 3;
const workoutId = 4;

/// 固定的測試播放清單(每次呼叫都是新的物件):
/// - 我的最愛:Charlie
/// - 最近播放:Bravo(3/3)、Alpha(3/1)
/// - 有歌詞、書籤:空
/// - Road trip(2/1 建立):Charlie、(曲庫已沒有的 `gone`)、Alpha、Bravo
/// - Workout(2/2 建立):空
List<PlaylistEntity> samplePlaylists() => [
  favoritesPlaylist(id: favoritesId, trackIds: ['c']),
  recentlyPlayedPlaylist(
    id: recentlyPlayedId,
    played: {'b': DateTime(2026, 3, 3), 'a': DateTime(2026, 3, 1)},
  ),
  withLyricsPlaylist(),
  bookmarksPlaylist(),
  playlist(
    roadTripId,
    'Road trip',
    trackIds: ['c', 'gone', 'a', 'b'],
    createdAt: DateTime(2026, 2, 1),
  ),
  playlist(workoutId, 'Workout', createdAt: DateTime(2026, 2, 2)),
];
