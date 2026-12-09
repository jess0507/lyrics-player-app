import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:seek_player/core/storage/preferences_service.dart';
import 'package:seek_player/features/library/models/collection_sort.dart';
import 'package:seek_player/features/library/models/library_section.dart';

/// 「媒體庫」播放清單 / 資料夾區塊上次套用的排序,持久化於本機
/// SharedPreferences,兩個區塊各記各的。沒有紀錄時為該區塊的預設排序。
///
/// 本地音樂區塊排的是曲目,另由 localMusicSortProvider 記錄,不經這裡。
class CollectionSortController
    extends FamilyNotifier<CollectionSort, LibrarySection> {
  PreferencesService get _prefs => ref.read(preferencesServiceProvider);

  String get _key => 'library.sort.section.${arg.name}';

  @override
  CollectionSort build(LibrarySection arg) => CollectionSort.fromStored(
    _prefs.getString(_key),
    allowed: arg == LibrarySection.folders
        ? CollectionSortField.forFolders
        : CollectionSortField.forPlaylists,
    fallback: arg == LibrarySection.folders
        ? CollectionSort.foldersDefault
        : CollectionSort.playlistsDefault,
  );

  void set(CollectionSort sort) {
    state = sort;
    _prefs.setString(_key, sort.stored);
  }
}

/// 參數為區塊:[LibrarySection.playlists] 或 [LibrarySection.folders]。
final collectionSortProvider =
    NotifierProvider.family<
      CollectionSortController,
      CollectionSort,
      LibrarySection
    >(CollectionSortController.new);
