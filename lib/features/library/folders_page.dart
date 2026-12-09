import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:seek_player/core/analytics/analytics_events.dart';
import 'package:seek_player/core/analytics/analytics_reporter.dart';
import 'package:seek_player/core/permissions/permission_service.dart';
import 'package:seek_player/features/library/widgets/folder_card.dart';
import 'package:seek_player/features/music_list/models/track.dart';
import 'package:seek_player/features/music_list/providers/music_library.dart';
import 'package:seek_player/features/playlists/models/track_folder.dart';
import 'package:seek_player/l10n/app_localizations.dart';
import 'package:seek_player/shared/widgets/app_logo_leading.dart';
import 'package:seek_player/shared/widgets/app_name_title.dart';
import 'package:seek_player/shared/widgets/empty_state_view.dart';
import 'package:seek_player/shared/widgets/rescan_button.dart';

/// 「媒體庫」分頁的資料夾區塊:依曲目所在目錄分組,每個資料夾一張卡片
/// (名稱、曲目數、前幾首曲名),點選進入該資料夾的曲目清單
/// (`/library/folder?path=...`,沿用本地音樂頁並只列該資料夾)。
class FoldersPage extends ConsumerStatefulWidget {
  const FoldersPage({super.key, this.header, this.appBarBuilder});

  /// 頂欄下方的區塊切換列(見 LibraryPage)。
  final Widget? header;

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
    final folders = TrackFolder.groupTracks(tracks);

    // 各資料夾的曲名預覽(依曲名排序,與資料夾卡片顯示一致)。
    final titlesByFolder = <String, List<String>>{};
    for (final track in tracks) {
      titlesByFolder
          .putIfAbsent(TrackFolder.dirOf(track.filePath), () => [])
          .add(track.title);
    }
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
          ?widget.header,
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
