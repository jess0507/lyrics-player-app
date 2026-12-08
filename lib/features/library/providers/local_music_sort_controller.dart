import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:seek_player/core/storage/preferences_service.dart';
import 'package:seek_player/features/tools/models/track_sort.dart';

/// 本地音樂曲目清單上次套用的排序,持久化於本機 SharedPreferences。
/// 以資料夾路徑為 family 參數:null 為「本地音樂」全部曲目的清單,
/// 其餘為「資料夾」區塊點進去的單一資料夾 — 各清單、各資料夾各記各的。
/// 沒有紀錄時為預設排序(加入時間由新到舊)。
class LocalMusicSortController extends FamilyNotifier<TrackSort, String?> {
  static const _allKey = 'library.sort.all';
  static const _folderKeyPrefix = 'library.sort.folder.';

  /// 值的格式為「欄位名稱:asc|desc」。
  static const _descending = 'desc';
  static const _ascending = 'asc';

  PreferencesService get _prefs => ref.read(preferencesServiceProvider);

  String get _key => arg == null ? _allKey : '$_folderKeyPrefix$arg';

  @override
  TrackSort build(String? arg) {
    final stored = _prefs.getString(_key);
    if (stored == null) return const TrackSort();
    // 舊版或毀損的值由 fromStored 回預設。
    final i = stored.lastIndexOf(':');
    final direction = i < 0 ? null : stored.substring(i + 1);
    return TrackSort.fromStored(
      i < 0 ? stored : stored.substring(0, i),
      switch (direction) {
        _descending => true,
        _ascending => false,
        _ => null,
      },
    );
  }

  void set(TrackSort sort) {
    state = sort;
    _prefs.setString(
      _key,
      '${sort.field.name}:${sort.descending ? _descending : _ascending}',
    );
  }
}

/// 參數為資料夾路徑;null 為「本地音樂」全部曲目的清單。
final localMusicSortProvider =
    NotifierProvider.family<LocalMusicSortController, TrackSort, String?>(
      LocalMusicSortController.new,
    );
