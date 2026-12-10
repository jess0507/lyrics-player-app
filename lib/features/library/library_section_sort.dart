import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:seek_player/core/analytics/analytics_events.dart';
import 'package:seek_player/core/analytics/analytics_reporter.dart';
import 'package:seek_player/features/library/models/collection_sort.dart';
import 'package:seek_player/features/library/models/library_section.dart';
import 'package:seek_player/features/library/providers/collection_sort_controller.dart';
import 'package:seek_player/features/library/providers/local_music_sort_controller.dart';
import 'package:seek_player/features/library/widgets/collection_sort_sheet.dart';
import 'package:seek_player/features/tools/widgets/track_sort_sheet.dart';
import 'package:seek_player/l10n/app_localizations.dart';

/// 開啟「媒體庫」[section] 區塊的排序面板,並記下使用者選的排序。
Future<void> editLibrarySectionSort(
  BuildContext context,
  WidgetRef ref,
  LibrarySection section,
) async {
  if (section == LibrarySection.localMusic) {
    return editLocalMusicSort(context, ref);
  }
  final l10n = AppLocalizations.of(context)!;
  final (title, fields, source) = switch (section) {
    LibrarySection.playlists || LibrarySection.localMusic => (
      l10n.library_sort_playlists_title,
      CollectionSortField.forPlaylists,
      AnalyticsSource.playlists,
    ),
    LibrarySection.folders => (
      l10n.library_sort_folders_title,
      CollectionSortField.forFolders,
      AnalyticsSource.folders,
    ),
  };
  final provider = collectionSortProvider(section);
  final sort = await showCollectionSortSheet(
    context,
    title: title,
    current: ref.read(provider),
    fields: fields,
  );
  if (sort == null || !context.mounted) return;
  logAnalyticsAction(
    LibraryAction.changeSort,
    source: source,
    option: sort.field,
  );
  ref.read(provider.notifier).set(sort);
}

/// 開啟本地音樂曲目的排序面板。排序依清單各自記錄:全部曲目一份
/// ([folderPath] 為 null)、每個資料夾各一份。
Future<void> editLocalMusicSort(
  BuildContext context,
  WidgetRef ref, {
  String? folderPath,
}) async {
  final provider = localMusicSortProvider(folderPath);
  final sort = await showTrackSortSheet(context, current: ref.read(provider));
  if (sort == null || !context.mounted) return;
  logAnalyticsAction(LibraryAction.changeSort, option: sort.field);
  ref.read(provider.notifier).set(sort);
}
