import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:seek_player/core/backup/backup_state_store.dart';
import 'package:seek_player/core/storage/app_database.dart';
import 'package:seek_player/core/storage/app_database_provider.dart';
import 'package:seek_player/core/storage/entity_companions.dart';
import 'package:seek_player/core/storage/unsaved_id.dart';
import 'package:seek_player/features/playlists/models/playlist_entity.dart';
import 'package:seek_player/features/tools/models/track_sort.dart';

/// 我的最愛清單 DB 內存名 fallback;僅初始化時寫入,UI 一律以在地化字串顯示。
const _defaultFavoritesFallbackName = 'Favorites';

/// 最近播放清單 DB 內存名 fallback;僅初始化時寫入,UI 一律以在地化字串顯示。
const _defaultRecentlyPlayedFallbackName = 'Recently Played';

/// 有歌詞清單 DB 內存名 fallback;僅初始化時寫入,UI 一律以在地化字串顯示。
const _defaultWithLyricsFallbackName = 'With Lyrics';

/// 書籤清單 DB 內存名 fallback;僅初始化時寫入,UI 一律以在地化字串顯示。
const _defaultBookmarksFallbackName = 'Bookmarks';

/// 最近播放上限筆數,超過時捨棄最舊的。
const _recentlyPlayedLimit = 200;

/// 播放清單的資料庫 CRUD。曲目以有序 trackId 清單保存,解析交給讀取端。
/// 每次使用者寫入都 markPlaylistModified,標記待推;實際上傳由
/// GoogleDriveBackupService 在回前景 / 連結 Drive / 統計重設時觸發,寫入當下不觸發推送。
///
/// 清單整份讀出、改完整份寫回,讀與寫包在同一個交易內。
class PlaylistRepository {
  PlaylistRepository(this._db, this._backupState);

  final AppDatabase _db;
  final BackupStateStore _backupState;

  $PlaylistsTable get _playlists => _db.playlists;

  /// 監聽所有播放清單(含初始值);排序交給衍生 provider。
  Stream<List<PlaylistEntity>> watchAll() => _db.select(_playlists).watch();

  /// 讀取全部清單(GoogleDriveBackupService 上傳快照用)。
  Future<List<PlaylistEntity>> getAll() => _db.select(_playlists).get();

  Future<PlaylistEntity?> _get(int id) =>
      (_db.select(_playlists)..where((t) => t.id.equals(id))).getSingleOrNull();

  Future<PlaylistEntity?> _favorites() =>
      (_db.select(_playlists)
            ..where((t) => t.isFavorites.equals(true))
            ..limit(1))
          .getSingleOrNull();

  Future<PlaylistEntity?> _recentlyPlayed() =>
      (_db.select(_playlists)
            ..where((t) => t.isRecentlyPlayed.equals(true))
            ..limit(1))
          .getSingleOrNull();

  /// 寫入(同 id 覆蓋),回傳該列的 id。
  Future<int> _put(PlaylistEntity playlist) async {
    final rowId = await _db
        .into(_playlists)
        .insertOnConflictUpdate(playlist.toCompanion());
    // 覆蓋既有那列時回傳的 rowid 不可靠,只有新配號的才採用。
    if (playlist.id == unsavedId) playlist.id = rowId;
    return playlist.id;
  }

  /// 讀出 [load] 的清單、套用 [apply]、有變動(回 true)才寫回並標記待推。
  Future<void> _modify(
    Future<PlaylistEntity?> Function() load,
    bool Function(PlaylistEntity playlist) apply,
  ) async {
    final changed = await _db.transaction(() async {
      final playlist = await load();
      if (playlist == null || !apply(playlist)) return false;
      await _put(playlist);
      return true;
    });
    if (changed) _backupState.markPlaylistModified();
  }

  /// 確保預設「我的最愛」清單存在;DB 內存名僅作 fallback(初始化時無
  /// [BuildContext] 可取在地化字串),UI 會以 [isFavorites] 覆寫顯示。
  /// 已存在則 no-op。
  /// 屬初始化而非使用者變更,不 markModified,避免全新安裝就觸發上傳。
  Future<void> ensureDefaultFavorites() => _db.transaction(() async {
    if (await _favorites() != null) return;
    await _put(
      PlaylistEntity()
        ..name = _defaultFavoritesFallbackName
        ..isFavorites = true
        ..createdAt = DateTime.now(),
    );
  });

  /// 確保預設「最近播放」清單存在;DB 內存名僅作 fallback,UI 會以
  /// [isRecentlyPlayed] 覆寫顯示。已存在則 no-op。
  /// 屬初始化而非使用者變更,不 markModified,避免全新安裝就觸發上傳。
  Future<void> ensureDefaultRecentlyPlayed() => _db.transaction(() async {
    if (await _recentlyPlayed() != null) return;
    await _put(
      PlaylistEntity()
        ..name = _defaultRecentlyPlayedFallbackName
        ..isRecentlyPlayed = true
        ..createdAt = DateTime.now(),
    );
  });

  /// 確保以保留 id([SystemPlaylistIds])辨識的預設清單(有歌詞、書籤)
  /// 存在,不吃自動配號。DB 內存名僅作 fallback,UI 會以
  /// [PlaylistEntitySystem] 的辨識覆寫顯示。已存在則 no-op。
  /// 屬初始化而非使用者變更,不 markModified,避免全新安裝就觸發上傳。
  Future<void> ensureDefaultReservedPlaylists() =>
      _db.transaction(_putReservedIfMissing);

  /// 須在寫入交易內呼叫。
  Future<void> _putReservedIfMissing() async {
    const reserved = {
      SystemPlaylistIds.withLyrics: _defaultWithLyricsFallbackName,
      SystemPlaylistIds.bookmarks: _defaultBookmarksFallbackName,
    };
    for (final MapEntry(key: id, value: name) in reserved.entries) {
      if (await _get(id) != null) continue;
      await _put(
        PlaylistEntity()
          ..id = id
          ..name = name
          ..createdAt = DateTime.now(),
      );
    }
  }

  /// 還原雲端備份(整份覆寫本機,含我的最愛)。
  /// 還原不算本機變更:不 markModified,避免還原後馬上又觸發上傳。
  ///
  /// 備份來自還沒有「有歌詞」/「書籤」清單的舊版時補建空的,不必等下次啟動。
  Future<void> restoreFromRemote(List<PlaylistEntity> playlists) =>
      _db.transaction(() async {
        await _db.delete(_playlists).go();
        for (final playlist in playlists) {
          await _put(playlist);
        }
        await _putReservedIfMissing();
      });

  /// 新增清單,回傳新 id。
  ///
  /// id 取現有清單最大值 + 1,不交給資料表自動配號:清單 id 會跨裝置
  /// 同步([restoreFromRemote] 寫入的是雲端備份檔內的 id),由這裡統一決定
  /// 才不會與還原進來的清單撞號。最大值從 0 起算,自建清單永遠是正數,
  /// 不會落進 [SystemPlaylistIds] 的負數區間。
  Future<int> create(String name) async {
    final id = await _db.transaction(() async {
      final maxId = (await getAll()).fold<int>(
        0,
        (max, p) => p.id > max ? p.id : max,
      );
      return _put(
        PlaylistEntity()
          ..id = maxId + 1
          ..name = name
          ..createdAt = DateTime.now(),
      );
    });
    _backupState.markPlaylistModified();
    return id;
  }

  /// 改名(我的最愛由 UI 擋下,不會走到這裡)。
  Future<void> rename(int id, String name) => _modify(() => _get(id), (pl) {
    pl.name = name;
    return true;
  });

  Future<void> delete(int id) async {
    final deleted = await (_db.delete(
      _playlists,
    )..where((t) => t.id.equals(id))).go();
    if (deleted > 0) _backupState.markPlaylistModified();
  }

  /// 加入一首(已存在則不重覆附加)。
  Future<void> addTrack(int id, String trackId) =>
      _modify(() => _get(id), (pl) {
        if (pl.trackIds.contains(trackId)) return false;
        pl.trackIds = [...pl.trackIds, trackId];
        return true;
      });

  Future<void> removeTrack(int id, String trackId) =>
      _modify(() => _get(id), (pl) {
        pl.trackIds = pl.trackIds.where((t) => t != trackId).toList();
        return true;
      });

  /// 記下詳細頁套用的排序;與目前相同時不寫入。
  Future<void> setSort(int id, TrackSort sort) => _modify(() => _get(id), (pl) {
    if (pl.sortField == sort.field.name &&
        pl.sortDescending == sort.descending) {
      return false;
    }
    pl
      ..sortField = sort.field.name
      ..sortDescending = sort.descending;
    return true;
  });

  /// 記下「剛從這個清單播放了曲目」(播放清單列表的「最近播放」排序用)。
  Future<void> markPlayed(int id) => _modify(() => _get(id), (pl) {
    pl.lastPlayedAt = DateTime.now();
    return true;
  });

  /// 一次加入多首,依 [trackIds] 順序附加在最後;已存在者略過。
  Future<void> addTracks(int id, List<String> trackIds) =>
      _modify(() => _get(id), (pl) {
        final existing = pl.trackIds.toSet();
        final toAdd = [
          for (final t in trackIds)
            if (existing.add(t)) t,
        ];
        if (toAdd.isEmpty) return false;
        pl.trackIds = [...pl.trackIds, ...toAdd];
        return true;
      });

  /// 一次移除多首。
  Future<void> removeTracks(int id, Set<String> trackIds) =>
      _modify(() => _get(id), (pl) {
        if (!pl.trackIds.any(trackIds.contains)) return false;
        pl.trackIds = pl.trackIds.where((t) => !trackIds.contains(t)).toList();
        return true;
      });

  /// 記一筆最近播放:該曲若已在清單中先移除,再插回最前面連同當下時間
  /// (最新播放永遠在最前),超過 [_recentlyPlayedLimit] 筆時捨棄最舊的。
  Future<void> recordRecentlyPlayed(String trackId) =>
      _modify(_recentlyPlayed, (pl) {
        final rest = pl.recentlyPlayed.where((e) => e.trackId != trackId);
        pl.recentlyPlayed = [
          RecentlyPlayedEntry()
            ..trackId = trackId
            ..playedAt = DateTime.now(),
          ...rest,
        ].take(_recentlyPlayedLimit).toList();
        return true;
      });

  /// 最近一次播放的曲目 trackId;沒有播放紀錄時為 null。
  Future<String?> lastPlayedTrackId() async =>
      (await _recentlyPlayed())?.recentlyPlayed.firstOrNull?.trackId;

  /// 清空「最近播放」清單。
  Future<void> clearRecentlyPlayed() => _modify(_recentlyPlayed, (pl) {
    if (pl.recentlyPlayed.isEmpty) return false;
    pl.recentlyPlayed = [];
    return true;
  });

  /// 整批覆寫順序(拖曳排序用)。
  Future<void> setTrackIds(int id, List<String> trackIds) =>
      _modify(() => _get(id), (pl) {
        pl.trackIds = trackIds;
        return true;
      });
}

final playlistRepositoryProvider = Provider<PlaylistRepository>(
  (ref) => PlaylistRepository(
    ref.watch(appDatabaseProvider),
    ref.watch(backupStateStoreProvider),
  ),
);
