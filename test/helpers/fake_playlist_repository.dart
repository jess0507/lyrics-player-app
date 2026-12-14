import 'dart:async';

import 'package:seek_player/features/playlists/models/playlist_entity.dart';
import 'package:seek_player/features/playlists/services/playlist_repository.dart';
import 'package:seek_player/features/tools/models/track_sort.dart';

/// 測試用播放清單 repository:清單放在記憶體,不開資料庫。行為比照
/// [PlaylistRepository] —— 每次寫入後整份重新送出,畫面跟著更新;
/// 測試可用 [all] / [byId] 檢查寫入後的內容。
///
/// 送出與回傳的都是複本(比照資料庫每次讀出新物件),衍生 provider 才比得出
/// 前後差異。
class FakePlaylistRepository implements PlaylistRepository {
  FakePlaylistRepository([Iterable<PlaylistEntity> initial = const []])
    : _playlists = [for (final p in initial) _copy(p)];

  final List<PlaylistEntity> _playlists;
  final _changes = StreamController<void>.broadcast();

  /// 目前全部清單的複本(依建立 / 加入的順序)。
  List<PlaylistEntity> get all => [for (final p in _playlists) _copy(p)];

  /// 指定 id 的清單複本;不存在為 null。
  PlaylistEntity? byId(int id) {
    final playlist = _find(id);
    return playlist == null ? null : _copy(playlist);
  }

  static PlaylistEntity _copy(PlaylistEntity p) => PlaylistEntity()
    ..id = p.id
    ..name = p.name
    ..trackIds = [...p.trackIds]
    ..createdAt = p.createdAt
    ..isFavorites = p.isFavorites
    ..isRecentlyPlayed = p.isRecentlyPlayed
    ..recentlyPlayed = [
      for (final e in p.recentlyPlayed)
        RecentlyPlayedEntry()
          ..trackId = e.trackId
          ..playedAt = e.playedAt,
    ]
    ..lastPlayedAt = p.lastPlayedAt
    ..sortField = p.sortField
    ..sortDescending = p.sortDescending;

  PlaylistEntity? _find(int id) =>
      _playlists.where((p) => p.id == id).firstOrNull;

  PlaylistEntity? get _recentlyPlayed =>
      _playlists.where((p) => p.isRecentlyPlayed).firstOrNull;

  void _notify() => _changes.add(null);

  /// 對 [playlist] 套用 [apply];有變動(回 true)才通知。
  void _modify(
    PlaylistEntity? playlist,
    bool Function(PlaylistEntity playlist) apply,
  ) {
    if (playlist == null || !apply(playlist)) return;
    _notify();
  }

  void _addIfMissing(bool Function(PlaylistEntity p) exists, PlaylistEntity p) {
    if (_playlists.any(exists)) return;
    _playlists.add(p);
    _notify();
  }

  @override
  Stream<List<PlaylistEntity>> watchAll() => Stream.multi((controller) {
    controller.add(all);
    final sub = _changes.stream.listen((_) => controller.add(all));
    controller.onCancel = sub.cancel;
  });

  @override
  Future<List<PlaylistEntity>> getAll() async => all;

  @override
  Future<void> ensureDefaultFavorites() async => _addIfMissing(
    (p) => p.isFavorites,
    PlaylistEntity()
      ..id = _nextId()
      ..name = 'Favorites'
      ..isFavorites = true
      ..createdAt = DateTime.now(),
  );

  @override
  Future<void> ensureDefaultRecentlyPlayed() async => _addIfMissing(
    (p) => p.isRecentlyPlayed,
    PlaylistEntity()
      ..id = _nextId()
      ..name = 'Recently Played'
      ..isRecentlyPlayed = true
      ..createdAt = DateTime.now(),
  );

  @override
  Future<void> ensureDefaultReservedPlaylists() async {
    const reserved = {
      SystemPlaylistIds.withLyrics: 'With Lyrics',
      SystemPlaylistIds.bookmarks: 'Bookmarks',
    };
    for (final MapEntry(key: id, value: name) in reserved.entries) {
      _addIfMissing(
        (p) => p.id == id,
        PlaylistEntity()
          ..id = id
          ..name = name
          ..createdAt = DateTime.now(),
      );
    }
  }

  @override
  Future<void> restoreFromRemote(List<PlaylistEntity> playlists) async {
    _playlists
      ..clear()
      ..addAll(playlists.map(_copy));
    _notify();
    await ensureDefaultReservedPlaylists();
  }

  int _nextId() =>
      _playlists.fold<int>(0, (max, p) => p.id > max ? p.id : max) + 1;

  @override
  Future<int> create(String name) async {
    final id = _nextId();
    _playlists.add(
      PlaylistEntity()
        ..id = id
        ..name = name
        ..createdAt = DateTime.now(),
    );
    _notify();
    return id;
  }

  @override
  Future<void> rename(int id, String name) async => _modify(_find(id), (pl) {
    pl.name = name;
    return true;
  });

  @override
  Future<void> delete(int id) async {
    final before = _playlists.length;
    _playlists.removeWhere((p) => p.id == id);
    if (_playlists.length != before) _notify();
  }

  @override
  Future<void> addTrack(int id, String trackId) async =>
      _modify(_find(id), (pl) {
        if (pl.trackIds.contains(trackId)) return false;
        pl.trackIds = [...pl.trackIds, trackId];
        return true;
      });

  @override
  Future<void> removeTrack(int id, String trackId) async =>
      _modify(_find(id), (pl) {
        pl.trackIds = pl.trackIds.where((t) => t != trackId).toList();
        return true;
      });

  @override
  Future<void> setSort(int id, TrackSort sort) async =>
      _modify(_find(id), (pl) {
        if (pl.sortField == sort.field.name &&
            pl.sortDescending == sort.descending) {
          return false;
        }
        pl
          ..sortField = sort.field.name
          ..sortDescending = sort.descending;
        return true;
      });

  @override
  Future<void> markPlayed(int id) async => _modify(_find(id), (pl) {
    pl.lastPlayedAt = DateTime.now();
    return true;
  });

  @override
  Future<void> addTracks(int id, List<String> trackIds) async =>
      _modify(_find(id), (pl) {
        final existing = pl.trackIds.toSet();
        final toAdd = [
          for (final t in trackIds)
            if (existing.add(t)) t,
        ];
        if (toAdd.isEmpty) return false;
        pl.trackIds = [...pl.trackIds, ...toAdd];
        return true;
      });

  @override
  Future<void> removeTracks(int id, Set<String> trackIds) async =>
      _modify(_find(id), (pl) {
        if (!pl.trackIds.any(trackIds.contains)) return false;
        pl.trackIds = pl.trackIds.where((t) => !trackIds.contains(t)).toList();
        return true;
      });

  @override
  Future<void> recordRecentlyPlayed(String trackId) async =>
      _modify(_recentlyPlayed, (pl) {
        pl.recentlyPlayed = [
          RecentlyPlayedEntry()
            ..trackId = trackId
            ..playedAt = DateTime.now(),
          ...pl.recentlyPlayed.where((e) => e.trackId != trackId),
        ];
        return true;
      });

  @override
  Future<String?> lastPlayedTrackId() async =>
      _recentlyPlayed?.recentlyPlayed.firstOrNull?.trackId;

  @override
  Future<void> clearRecentlyPlayed() async => _modify(_recentlyPlayed, (pl) {
    if (pl.recentlyPlayed.isEmpty) return false;
    pl.recentlyPlayed = [];
    return true;
  });

  @override
  Future<void> setTrackIds(int id, List<String> trackIds) async =>
      _modify(_find(id), (pl) {
        pl.trackIds = [...trackIds];
        return true;
      });
}
