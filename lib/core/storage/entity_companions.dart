import 'package:drift/drift.dart';
import 'package:seek_player/core/storage/app_database.dart';
import 'package:seek_player/core/storage/unsaved_id.dart';
import 'package:seek_player/features/bookmarks/models/bookmark_entity.dart';
import 'package:seek_player/features/lyrics/models/lyrics_entity.dart';
import 'package:seek_player/features/music_list/models/track_entity.dart';
import 'package:seek_player/features/playlists/models/playlist_entity.dart';
import 'package:seek_player/features/profile/statistics/models/daily_track_stat_entity.dart';
import 'package:seek_player/features/profile/statistics/models/period_stat_entity.dart';

// entity → drift companion(寫入用)。id 還是 [unsavedId] 的不帶 id,
// 由資料表配號。

Value<int> _id(int id) => id == unsavedId ? const Value.absent() : Value(id);

extension TrackEntityCompanion on TrackEntity {
  TracksCompanion toCompanion() => TracksCompanion(
    id: _id(id),
    path: Value(path),
    trackId: Value(trackId),
    sizeBytes: Value(sizeBytes),
    modifiedMs: Value(modifiedMs),
    title: Value(title),
    artist: Value(artist),
    album: Value(album),
    albumId: Value(albumId),
    durationMs: Value(durationMs),
    coverImagePath: Value(coverImagePath),
    coverColorValue: Value(coverColorValue),
    lyricsSha256: Value(lyricsSha256),
    addedAt: Value(addedAt),
    updatedAt: Value(updatedAt),
  );
}

extension LyricsEntityCompanion on LyricsEntity {
  TrackLyricsCompanion toCompanion() => TrackLyricsCompanion(
    id: _id(id),
    trackId: Value(trackId),
    title: Value(title),
    format: Value(format),
    source: Value(source),
    kind: Value(kind),
    content: Value(content),
    jobId: Value(jobId),
    addedAt: Value(addedAt),
  );
}

extension PlaylistEntityCompanion on PlaylistEntity {
  PlaylistsCompanion toCompanion() => PlaylistsCompanion(
    id: _id(id),
    name: Value(name),
    trackIds: Value(trackIds),
    createdAt: Value(createdAt),
    isFavorites: Value(isFavorites),
    isRecentlyPlayed: Value(isRecentlyPlayed),
    recentlyPlayed: Value(recentlyPlayed),
    lastPlayedAt: Value(lastPlayedAt),
    sortField: Value(sortField),
    sortDescending: Value(sortDescending),
  );
}

extension BookmarkEntityCompanion on BookmarkEntity {
  BookmarksCompanion toCompanion() => BookmarksCompanion(
    id: _id(id),
    uuid: Value(uuid),
    trackId: Value(trackId),
    title: Value(title),
    positionMs: Value(positionMs),
    note: Value(note),
    createdAt: Value(createdAt),
  );
}

extension DailyTrackStatEntityCompanion on DailyTrackStatEntity {
  DailyTrackStatsCompanion toCompanion() => DailyTrackStatsCompanion(
    id: _id(id),
    day: Value(day),
    trackId: Value(trackId),
    title: Value(title),
    playCount: Value(playCount),
    listenMs: Value(listenMs),
  );
}

extension PeriodStatEntityCompanion on PeriodStatEntity {
  PeriodStatsCompanion toCompanion() => PeriodStatsCompanion(
    id: _id(id),
    period: Value(period),
    playCount: Value(playCount),
    listenMs: Value(listenMs),
  );
}
