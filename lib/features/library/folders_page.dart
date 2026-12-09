import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:seek_player/core/analytics/analytics_events.dart';
import 'package:seek_player/core/analytics/analytics_reporter.dart';
import 'package:seek_player/core/permissions/permission_service.dart';
import 'package:seek_player/features/library/models/collection_sort.dart';
import 'package:seek_player/features/library/models/library_section.dart';
import 'package:seek_player/features/library/providers/collection_sort_controller.dart';
import 'package:seek_player/features/library/widgets/collection_sort_sheet.dart';
import 'package:seek_player/features/library/widgets/folder_card.dart';
import 'package:seek_player/features/library/widgets/library_sort_button.dart';
import 'package:seek_player/features/music_list/models/track.dart';
import 'package:seek_player/features/music_list/providers/music_library.dart';
import 'package:seek_player/features/playlists/models/track_folder.dart';
import 'package:seek_player/features/tools/providers/track_file_stats_provider.dart';
import 'package:seek_player/features/tools/providers/track_play_stats_provider.dart';
import 'package:seek_player/l10n/app_localizations.dart';
import 'package:seek_player/shared/widgets/app_logo_leading.dart';
import 'package:seek_player/shared/widgets/app_name_title.dart';
import 'package:seek_player/shared/widgets/empty_state_view.dart';
import 'package:seek_player/shared/widgets/rescan_button.dart';

/// 「媒體庫」分頁的資料夾區塊:依曲目所在目錄分組,每個資料夾一張卡片
/// (名稱、曲目數、前幾首曲名),點選進入該資料夾的曲目清單
/// (`/library/folder?path=...`,沿用本地音樂頁並只列該資料夾)。
/// 可依加入時間 / 播放次數 / 名稱 / 曲目數排序,排序會記在本機
/// (見 collectionSortProvider)。
class FoldersPage extends ConsumerStatefulWidget {
  const FoldersPage({super.key, this.headerBuilder, this.appBarBuilder});

  /// 頂欄下方的區塊切換列(見 LibraryPage);trailing 是要放在該列最右側的
  /// 動作按鈕(排序)。
  final Widget Function({Widget? trailing})? headerBuilder;

  /// 包住頂欄的包裝(見 LibraryPage):左右滑動切換區塊時讓頂欄留在原位。
  final PreferredSizeWidget Function(AppBar appBar)? appBarBuilder;

  /// 進入資料夾曲目清單的路由。
  static String folderLocation(String path) =>
      Uri(path: '/library/folder', queryParameters: {'path': path}).toString();

  @override
  ConsumerState<FoldersPage> createState() => _FoldersPageState();
}

class _FoldersPageState extends ConsumerState<FoldersPage> {
  bool _scanning = false;

  /// 確保權限後重新掃描裝置音樂庫(下拉清單 / 空狀態按鈕觸發)。
  /// 回傳的 Future 在掃描結束時完成,下拉的 RefreshIndicator 據此收起。
  Future<void> _rescan() async {
    logAnalyticsAction(LibraryAction.rescan);
    final granted = await permissionService.ensureAudioPermission(context);
    if (!granted || !mounted) return;

    setState(() => _scanning = true);
    try {
      await ref.read(musicLibraryProvider.notifier).refresh();
    } finally {
      if (mounted) setState(() => _scanning = false);
    }
  }

  Future<void> _editSort() async {
    final provider = collectionSortProvider(LibrarySection.folders);
    final sort = await showCollectionSortSheet(
      context,
      title: AppLocalizations.of(context)!.library_sort_folders_title,
      current: ref.read(provider),
      fields: CollectionSortField.forFolders,
    );
    if (sort == null) return;
    logAnalyticsAction(
      LibraryAction.changeSort,
      source: AnalyticsSource.folders,
      option: sort.field,
    );
    ref.read(provider.notifier).set(sort);
  }

  void _open(TrackFolder folder) {
    // option = 是否選「全部」;不送資料夾路徑。
    logAnalyticsAction(LibraryAction.filterFolder, option: false);
    context.push(FoldersPage.folderLocation(folder.path));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final library = ref.watch(musicLibraryProvider);
    final tracks = library.valueOrNull ?? const <Track>[];
    final stats = ref.watch(trackFileStatsProvider).valueOrNull ?? const {};
    final plays = ref.watch(trackPlayStatsProvider);
    final sort = ref.watch(collectionSortProvider(LibrarySection.folders));

    // 各資料夾的曲名預覽(依曲名排序,與資料夾卡片顯示一致),
    // 以及排序用的最新加入時間、播放次數加總。
    final titlesByFolder = <String, List<String>>{};
    final latestByFolder = <String, DateTime>{};
    final playsByFolder = <String, int>{};
    for (final track in tracks) {
      final dir = TrackFolder.dirOf(track.filePath);
      titlesByFolder.putIfAbsent(dir, () => []).add(track.title);
      final modified = stats[track.filePath]?.modified;
      final latest = latestByFolder[dir];
      if (modified != null && (latest == null || modified.isAfter(latest))) {
        latestByFolder[dir] = modified;
      }
      playsByFolder[dir] =
          (playsByFolder[dir] ?? 0) + (plays[track.trackId]?.playCount ?? 0);
    }
    // groupTracks 已依名稱排好,值相同的資料夾維持名稱順序。
    final folders = sort.apply(
      TrackFolder.groupTracks(tracks),
      timeAdded: (f) => latestByFolder[f.path],
      playCount: (f) => playsByFolder[f.path] ?? 0,
      name: (f) => f.name,
      trackCount: (f) => f.trackCount,
    );
    for (final titles in titlesByFolder.values) {
      titles.sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase()));
    }

    final appBar = AppBar(
      leading: const AppLogoLeading(),
      title: const AppNameTitle(),
    );
    return Scaffold(
      appBar: widget.appBarBuilder?.call(appBar) ?? appBar,
      body: Column(
        children: [
          // 排序按鈕固定顯示(與其他區塊一致),切換區塊時才不會變動。
          ?widget.headerBuilder?.call(
            trailing: LibrarySortButton(onPressed: _editSort),
          ),
          Expanded(
            child: tracks.isEmpty && (_scanning || library.isLoading)
                ? const Center(child: CircularProgressIndicator())
                : folders.isEmpty
                ? EmptyStateView(
                    message: l10n.music_empty,
                    action: RescanButton(onPressed: _rescan),
                  )
                // 下拉清單重新掃描;掃描期間由 RefreshIndicator 的轉圈提示進度。
                : RefreshIndicator(
                    onRefresh: _rescan,
                    child: ListView.builder(
                      // 資料夾少到不滿一頁時也要能下拉。
                      physics: const AlwaysScrollableScrollPhysics(),
                      // 內容會延伸到半透明的底部導覽列後方,底部補上其高度,最後一列才不會被蓋住。
                      padding: EdgeInsets.only(
                        top: 4,
                        bottom: 16 + MediaQuery.paddingOf(context).bottom,
                      ),
                      itemCount: folders.length,
                      itemBuilder: (context, index) {
                        final folder = folders[index];
                        return FolderCard(
                          key: ValueKey(folder.path),
                          folder: folder,
                          previewTitles:
                              titlesByFolder[folder.path] ?? const [],
                          onTap: () => _open(folder),
                        );
                      },
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
