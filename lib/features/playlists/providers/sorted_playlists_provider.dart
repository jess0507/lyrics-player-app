import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:seek_player/features/library/models/collection_sort.dart';
import 'package:seek_player/features/library/models/library_section.dart';
import 'package:seek_player/features/library/providers/collection_sort_controller.dart';
import 'package:seek_player/features/playlists/models/playlist_display_name.dart';
import 'package:seek_player/features/playlists/models/playlist_entity.dart';
import 'package:seek_player/features/playlists/providers/playlists_provider.dart';
import 'package:seek_player/l10n/app_localizations.dart';

/// 「媒體庫 › 播放清單」要顯示的清單,已依使用者選的排序
/// (collectionSortProvider)排好。參數為畫面語系:系統清單的名稱是在地化
/// 字串,依名稱排序時要用顯示的名稱比。
///
/// 依建立時間排序(含預設的新到舊)時,使用者清單在前、系統清單(我的最愛、
/// 最近播放、有歌詞、書籤)依固定順序在後 — 系統清單的建立時間沒有意義;
/// playlistsProvider 本身的順序(系統清單在前)留給「加入播放清單」等處用。
/// 依最近播放 / 名稱排序時,系統清單就和使用者清單一起排。
final sortedPlaylistsProvider = Provider.autoDispose
    .family<List<PlaylistEntity>, Locale>((ref, locale) {
      final all = ref.watch(playlistsProvider).valueOrNull ?? const [];
      final sort = ref.watch(collectionSortProvider(LibrarySection.playlists));
      final l10n = _lookupL10n(locale);

      List<PlaylistEntity> applySort(
        CollectionSort sort,
        Iterable<PlaylistEntity> items,
      ) => sort.apply(
        [...items],
        timeAdded: (p) => p.createdAt,
        lastPlayed: (p) => p.lastPlayedAt,
        name: (p) => playlistDisplayName(p, l10n),
      );

      final system = all.where((p) => p.isSystem);
      final user = all.where((p) => !p.isSystem);
      if (sort.field == CollectionSortField.timeAdded) {
        return [...applySort(sort, user), ...system];
      }
      // 預設順序:使用者清單依建立時間新到舊,系統清單在後。
      // 排序值相同的清單維持預設順序(apply 是穩定排序):還沒從任何清單播放過
      // 時,依最近播放排序看到的就是預設順序;沒播放過的清單之間也是。
      return applySort(sort, [
        ...applySort(CollectionSort.playlistsDefault, user),
        ...system,
      ]);
    });

/// 不支援的語系回退英文。
AppLocalizations _lookupL10n(Locale locale) {
  try {
    return lookupAppLocalizations(locale);
  } catch (_) {
    return lookupAppLocalizations(const Locale('en'));
  }
}
