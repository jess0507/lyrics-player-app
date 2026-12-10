import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar_community/isar.dart';
import 'package:seek_player/core/storage/isar_service.dart';
import 'package:seek_player/core/backup/backup_state_store.dart';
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

/// 播放清單的 Isar CRUD。曲目以有序 trackId 清單保存,解析交給讀取端。
/// 每次使用者寫入都 markPlaylistModified,標記待推;實際上傳由
/// GoogleDriveBackupService 在回前景 / 連結 Drive / 統計重設時觸發,寫入當下不觸發推送。
///
/// 交易一律用 writeTxnSync:Isar 禁止 async 交易進行中執行任何 sync
/// 操作(統計在播放時每 5 秒 writeTxnSync 取樣,async 交易的 await 空檔
/// 一旦被取樣撞上就丟 "Cannot perform this operation from within an
/// active transaction");sync 交易同步執行完畢、不讓出 event loop,
/// 不存在被撞的空檔。清單資料量小,同步寫入不影響 UI。
class PlaylistRepository {
  PlaylistRepository(this._isar, this._backupState);

  final Isar _isar;
  final BackupStateStore _backupState;

  IsarCollection<PlaylistEntity> get _col => _isar.playlistEntitys;

  /// 監聽所有播放清單(含初始值);排序交給衍生 provider。
  Stream<List<PlaylistEntity>> watchAll() =>
      _col.where().watch(fireImmediately: true);

  /// 同步讀取全部清單(GoogleDriveBackupService 上傳快照用)。
  List<PlaylistEntity> getAllSync() => _col.where().findAllSync();

  /// 確保預設「我的最愛」清單存在;DB 內存名僅作 fallback(初始化時無
  /// [BuildContext] 可取在地化字串),UI 會以 [isFavorites] 覆寫顯示。
  /// 已存在則 no-op。
  /// 屬初始化而非使用者變更,不 markModified,避免全新安裝就觸發上傳。
  Future<void> ensureDefaultFavorites() async {
    final existing = _col.filter().isFavoritesEqualTo(true).findFirstSync();
    if (existing != null) return;
    _isar.writeTxnSync(
      () => _col.putSync(
        PlaylistEntity()
          ..name = _defaultFavoritesFallbackName
          ..isFavorites = true
          ..createdAt = DateTime.now(),
      ),
    );
  }

  /// 確保預設「最近播放」清單存在;DB 內存名僅作 fallback,UI 會以
  /// [isRecentlyPlayed] 覆寫顯示。已存在則 no-op。
  /// 屬初始化而非使用者變更,不 markModified,避免全新安裝就觸發上傳。
  Future<void> ensureDefaultRecentlyPlayed() async {
    final existing = _col
        .filter()
        .isRecentlyPlayedEqualTo(true)
        .findFirstSync();
    if (existing != null) return;
    _isar.writeTxnSync(
      () => _col.putSync(
        PlaylistEntity()
          ..name = _defaultRecentlyPlayedFallbackName
          ..isRecentlyPlayed = true
          ..createdAt = DateTime.now(),
      ),
    );
  }

  /// 確保以保留 id([SystemPlaylistIds])辨識的預設清單(有歌詞、書籤)
  /// 存在,不吃 autoIncrement。DB 內存名僅作 fallback,UI 會以
  /// [PlaylistEntitySystem] 的辨識覆寫顯示。已存在則 no-op。
  /// 屬初始化而非使用者變更,不 markModified,避免全新安裝就觸發上傳。
  Future<void> ensureDefaultReservedPlaylists() async {
    _isar.writeTxnSync(_putReservedIfMissing);
  }

  /// 須在寫入交易內呼叫。
  void _putReservedIfMissing() {
    const reserved = {
      SystemPlaylistIds.withLyrics: _defaultWithLyricsFallbackName,
      SystemPlaylistIds.bookmarks: _defaultBookmarksFallbackName,
    };
    for (final MapEntry(key: id, value: name) in reserved.entries) {
      if (_col.getSync(id) != null) continue;
      _col.putSync(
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
  Future<void> restoreFromRemote(List<PlaylistEntity> playlists) async {
    _isar.writeTxnSync(() {
      _col.clearSync();
      _col.putAllSync(playlists);
      _putReservedIfMissing();
    });
  }

  /// 新增清單,回傳新 id。
  ///
  /// id 取現有清單最大值 + 1,不吃 Isar 內建 autoIncrement 計數器：
  /// 該計數器不會因 [restoreFromRemote] 寫入的外來 id（雲端備份檔內的
  /// 清單 id）往前跳號,若沿用會導致新清單 id 撞號、覆寫掉剛還原
  /// 的清單。最大值從 0 起算,自建清單永遠是正數,不會落進
  /// [SystemPlaylistIds] 的負數區間。
  Future<int> create(String name) async {
    final id = _isar.writeTxnSync(() {
      final maxId = _col.where().findAllSync().fold<int>(
        0,
        (max, p) => p.id > max ? p.id : max,
      );
      return _col.putSync(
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
  Future<void> rename(int id, String name) async {
    final changed = _isar.writeTxnSync(() {
      final pl = _col.getSync(id);
      if (pl == null) return false;
      pl.name = name;
      _col.putSync(pl);
      return true;
    });
    if (changed) _backupState.markPlaylistModified();
  }

  Future<void> delete(int id) async {
    final deleted = _isar.writeTxnSync(() => _col.deleteSync(id));
    if (deleted) _backupState.markPlaylistModified();
  }

  /// 加入一首(已存在則不重覆附加)。
  Future<void> addTrack(int id, String trackId) async {
    final changed = _isar.writeTxnSync(() {
      final pl = _col.getSync(id);
      if (pl == null || pl.trackIds.contains(trackId)) return false;
      pl.trackIds = [...pl.trackIds, trackId];
      _col.putSync(pl);
      return true;
    });
    if (changed) _backupState.markPlaylistModified();
  }

  Future<void> removeTrack(int id, String trackId) async {
    final changed = _isar.writeTxnSync(() {
      final pl = _col.getSync(id);
      if (pl == null) return false;
      pl.trackIds = pl.trackIds.where((t) => t != trackId).toList();
      _col.putSync(pl);
      return true;
    });
    if (changed) _backupState.markPlaylistModified();
  }

  /// 記下詳細頁套用的排序;與目前相同時不寫入。
  Future<void> setSort(int id, TrackSort sort) async {
    final changed = _isar.writeTxnSync(() {
      final pl = _col.getSync(id);
      if (pl == null ||
          (pl.sortField == sort.field.name &&
              pl.sortDescending == sort.descending)) {
        return false;
      }
      pl
        ..sortField = sort.field.name
        ..sortDescending = sort.descending;
      _col.putSync(pl);
      return true;
    });
    if (changed) _backupState.markPlaylistModified();
  }

  /// 記下「剛從這個清單播放了曲目」(播放清單列表的「最近播放」排序用)。
  Future<void> markPlayed(int id) async {
    final changed = _isar.writeTxnSync(() {
      final pl = _col.getSync(id);
      if (pl == null) return false;
      pl.lastPlayedAt = DateTime.now();
      _col.putSync(pl);
      return true;
    });
    if (changed) _backupState.markPlaylistModified();
  }

  /// 一次加入多首,依 [trackIds] 順序附加在最後;已存在者略過。
  Future<void> addTracks(int id, List<String> trackIds) async {
    final changed = _isar.writeTxnSync(() {
      final pl = _col.getSync(id);
      if (pl == null) return false;
      final existing = pl.trackIds.toSet();
      final toAdd = [
        for (final t in trackIds)
          if (existing.add(t)) t,
      ];
      if (toAdd.isEmpty) return false;
      pl.trackIds = [...pl.trackIds, ...toAdd];
      _col.putSync(pl);
      return true;
    });
    if (changed) _backupState.markPlaylistModified();
  }

  /// 一次移除多首。
  Future<void> removeTracks(int id, Set<String> trackIds) async {
    final changed = _isar.writeTxnSync(() {
      final pl = _col.getSync(id);
      if (pl == null || !pl.trackIds.any(trackIds.contains)) return false;
      pl.trackIds = pl.trackIds.where((t) => !trackIds.contains(t)).toList();
      _col.putSync(pl);
      return true;
    });
    if (changed) _backupState.markPlaylistModified();
  }

  /// 記一筆最近播放:該曲若已在清單中先移除,再插回最前面連同當下時間
  /// (最新播放永遠在最前),超過 [_recentlyPlayedLimit] 筆時捨棄最舊的。
  Future<void> recordRecentlyPlayed(String trackId) async {
    final changed = _isar.writeTxnSync(() {
      final pl = _col.filter().isRecentlyPlayedEqualTo(true).findFirstSync();
      if (pl == null) return false;
      final rest = pl.recentlyPlayed.where((e) => e.trackId != trackId);
      pl.recentlyPlayed = [
        RecentlyPlayedEntry()
          ..trackId = trackId
          ..playedAt = DateTime.now(),
        ...rest,
      ].take(_recentlyPlayedLimit).toList();
      _col.putSync(pl);
      return true;
    });
    if (changed) _backupState.markPlaylistModified();
  }

  /// 最近一次播放的曲目 trackId;沒有播放紀錄時為 null。
  String? lastPlayedTrackIdSync() => _col
      .filter()
      .isRecentlyPlayedEqualTo(true)
      .findFirstSync()
      ?.recentlyPlayed
      .firstOrNull
      ?.trackId;

  /// 清空「最近播放」清單。
  Future<void> clearRecentlyPlayed() async {
    final changed = _isar.writeTxnSync(() {
      final pl = _col.filter().isRecentlyPlayedEqualTo(true).findFirstSync();
      if (pl == null || pl.recentlyPlayed.isEmpty) return false;
      pl.recentlyPlayed = [];
      _col.putSync(pl);
      return true;
    });
    if (changed) _backupState.markPlaylistModified();
  }

  /// 整批覆寫順序(拖曳排序用)。
  Future<void> setTrackIds(int id, List<String> trackIds) async {
    final changed = _isar.writeTxnSync(() {
      final pl = _col.getSync(id);
      if (pl == null) return false;
      pl.trackIds = trackIds;
      _col.putSync(pl);
      return true;
    });
    if (changed) _backupState.markPlaylistModified();
  }
}

final playlistRepositoryProvider = Provider<PlaylistRepository>(
  (ref) => PlaylistRepository(
    ref.watch(isarProvider),
    ref.watch(backupStateStoreProvider),
  ),
);
