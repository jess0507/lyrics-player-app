import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:seek_player/core/analytics/analytics_events.dart';
import 'package:seek_player/core/analytics/analytics_reporter.dart';
import 'package:seek_player/core/permissions/permission_service.dart';
import 'package:seek_player/features/library/providers/sorted_folders_provider.dart';
import 'package:seek_player/features/library/widgets/folder_card.dart';
import 'package:seek_player/features/music_list/providers/music_library.dart';
import 'package:seek_player/features/playlists/models/track_folder.dart';
import 'package:seek_player/l10n/app_localizations.dart';
import 'package:seek_player/shared/widgets/empty_state_view.dart';
import 'package:seek_player/shared/widgets/rescan_button.dart';

/// 「媒體庫」分頁的資料夾區塊:依曲目所在目錄分組,每個資料夾一張卡片
/// (名稱、曲目數、前幾首曲名),點選進入該資料夾的曲目清單
/// (`/library/folder?path=...`,沿用本地音樂頁並只列該資料夾)。
/// 可依加入時間 / 最近播放 / 名稱排序,排序會記在本機
/// (見 collectionSortProvider);分組與排序由 sortedFoldersProvider 算好。
///
/// 只有清單內容:頂欄、區塊切換列與排序按鈕由 LibraryPage 提供、各區塊共用。
class FoldersPage extends ConsumerStatefulWidget {
  const FoldersPage({super.key});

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

  void _open(TrackFolder folder) {
    // option = 是否選「全部」;不送資料夾路徑。
    logAnalyticsAction(LibraryAction.filterFolder, option: false);
    context.push(FoldersPage.folderLocation(folder.path));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    // 分組、曲名預覽與排序都在 provider 算好,這裡只負責畫。
    final folders = ref.watch(sortedFoldersProvider);
    final loading = ref.watch(musicLibraryProvider.select((l) => l.isLoading));

    if (folders.isEmpty && (_scanning || loading)) {
      return const Center(child: CircularProgressIndicator());
    }
    if (folders.isEmpty) {
      return EmptyStateView(
        message: l10n.music_empty,
        action: RescanButton(onPressed: _rescan),
      );
    }
    // 下拉清單重新掃描;掃描期間由 RefreshIndicator 的轉圈提示進度。
    return RefreshIndicator(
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
          final summary = folders[index];
          return FolderCard(
            key: ValueKey(summary.folder.path),
            folder: summary.folder,
            previewTitles: summary.previewTitles,
            onTap: () => _open(summary.folder),
          );
        },
      ),
    );
  }
}
