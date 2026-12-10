import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:seek_player/features/bookmarks/providers/output_bookmark_items_provider.dart';
import 'package:seek_player/core/analytics/analytics_events.dart';
import 'package:seek_player/core/analytics/analytics_reporter.dart';
import 'package:seek_player/features/library/models/collection_sort.dart';
import 'package:seek_player/features/library/models/library_section.dart';
import 'package:seek_player/features/library/providers/collection_sort_controller.dart';
import 'package:seek_player/features/library/widgets/collection_sort_sheet.dart';
import 'package:seek_player/features/library/widgets/library_sort_button.dart';
import 'package:seek_player/features/playlists/models/playlist_display_name.dart';
import 'package:seek_player/features/playlists/models/playlist_entity.dart';
import 'package:seek_player/features/playlists/playlist_detail_page.dart';
import 'package:seek_player/features/playlists/providers/playlist_tracks_provider.dart';
import 'package:seek_player/features/playlists/providers/playlists_provider.dart';
import 'package:seek_player/features/playlists/providers/recently_played_provider.dart';
import 'package:seek_player/features/playlists/services/playlist_repository.dart';
import 'package:seek_player/features/playlists/widgets/new_playlist_card.dart';
import 'package:seek_player/features/playlists/widgets/playlist_actions_sheet.dart';
import 'package:seek_player/features/playlists/widgets/playlist_card.dart';
import 'package:seek_player/features/playlists/widgets/playlist_name_dialog.dart';
import 'package:seek_player/features/playlists/widgets/playlist_type_icon.dart';
import 'package:seek_player/l10n/app_localizations.dart';
import 'package:seek_player/shared/widgets/app_logo_leading.dart';
import 'package:seek_player/shared/widgets/app_name_title.dart';

/// 「媒體庫」分頁的播放清單區塊:使用者清單在前,我的最愛、最近播放等系統清單在後,
/// 可新增 / 重新命名 / 刪除其他使用者清單。
/// 可依建立時間 / 最近播放 / 名稱排序,排序會記在本機
/// (見 collectionSortProvider)。依建立時間排序時系統清單固定排在後面、
/// 順序不變;依最近播放 / 名稱排序則和使用者清單一起排。
class PlaylistsPage extends ConsumerStatefulWidget {
  const PlaylistsPage({super.key, this.headerBuilder, this.appBarBuilder});

  /// 頂欄下方的區塊切換列(見 LibraryPage);trailing 是要放在該列最右側的
  /// 動作按鈕(排序)。
  final Widget Function({Widget? trailing})? headerBuilder;

  /// 包住頂欄的包裝(見 LibraryPage):左右滑動切換區塊時讓頂欄留在原位。
  final PreferredSizeWidget Function(AppBar appBar)? appBarBuilder;

  @override
  ConsumerState<PlaylistsPage> createState() => _PlaylistsPageState();
}

class _PlaylistsPageState extends ConsumerState<PlaylistsPage> {
  Future<void> _create(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    final name = await showPlaylistNameDialog(
      context,
      title: l10n.playlist_new,
    );
    if (name == null) return;
    logAnalyticsAction(
      PlaylistAction.create,
      source: AnalyticsSource.playlists,
    );
    final id = await ref.read(playlistRepositoryProvider).create(name);
    if (!context.mounted) return;
    // 新建的清單是空的:進詳細頁後直接疊上「增加項目」頁,返回即回到
    // 這個清單(見 PlaylistDetailPage.openAddTracksOnOpen)。
    context.push(
      '/library/playlists/$id?${PlaylistDetailPage.addTracksQuery}=1',
    );
  }

  Future<void> _editSort() async {
    final provider = collectionSortProvider(LibrarySection.playlists);
    final sort = await showCollectionSortSheet(
      context,
      title: AppLocalizations.of(context)!.library_sort_playlists_title,
      current: ref.read(provider),
      fields: CollectionSortField.forPlaylists,
    );
    if (sort == null) return;
    logAnalyticsAction(
      LibraryAction.changeSort,
      source: AnalyticsSource.playlists,
      option: sort.field,
    );
    ref.read(provider.notifier).set(sort);
  }

  Future<void> _rename(
    BuildContext context,
    WidgetRef ref,
    PlaylistEntity playlist,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final name = await showPlaylistNameDialog(
      context,
      title: l10n.playlist_rename,
      initialName: playlist.name,
    );
    if (name == null) return;
    logAnalyticsAction(PlaylistAction.rename);
    await ref.read(playlistRepositoryProvider).rename(playlist.id, name);
  }

  Future<void> _delete(
    BuildContext context,
    WidgetRef ref,
    PlaylistEntity playlist,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.playlist_delete),
        content: Text(l10n.playlist_delete_confirm(playlist.name)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.common_cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.common_delete),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    logAnalyticsAction(PlaylistAction.delete);
    await ref.read(playlistRepositoryProvider).delete(playlist.id);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final all = ref.watch(playlistsProvider).valueOrNull ?? const [];
    // 依建立時間排序(含預設的新到舊)時,使用者清單在前、系統清單(我的最愛、
    // 最近播放、有歌詞、書籤)依固定順序在後 — 系統清單的建立時間沒有意義;
    // playlistsProvider 本身的順序(系統清單在前)留給「加入播放清單」等處用。
    // 依最近播放 / 名稱排序時,系統清單就和使用者清單一起排。
    final sort = ref.watch(collectionSortProvider(LibrarySection.playlists));
    final pinSystem = sort.field == CollectionSortField.timeAdded;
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
    // 預設順序:使用者清單依建立時間新到舊,系統清單在後。
    final defaultOrder = [
      ...applySort(
        CollectionSort.playlistsDefault,
        all.where((p) => !p.isSystem),
      ),
      ...system,
    ];
    // 排序值相同的清單維持預設順序(apply 是穩定排序):還沒從任何清單播放過
    // 時,依最近播放排序看到的就是預設順序;沒播放過的清單之間也是。
    final playlists = pinSystem
        ? [...applySort(sort, all.where((p) => !p.isSystem)), ...system]
        : applySort(sort, defaultOrder);

    final appBar = AppBar(
      // 分頁根頁沒有返回鍵,左側改放 app 圖示。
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
          Expanded(child: _buildList(l10n, playlists)),
        ],
      ),
    );
  }

  Widget _buildList(AppLocalizations l10n, List<PlaylistEntity> playlists) {
    // 第一列固定是「新增播放清單」卡片,其後才是各清單。
    return ListView.builder(
      // 內容會延伸到半透明的底部導覽列後方,底部補上其高度,最後一列才不會被蓋住。
      padding: EdgeInsets.only(
        top: 4,
        bottom: 16 + MediaQuery.paddingOf(context).bottom,
      ),
      itemCount: playlists.length + 1,
      itemBuilder: (context, index) {
        if (index == 0) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: double.infinity,
                child: NewPlaylistCard(
                  label: l10n.playlist_new,
                  onTap: () => _create(context, ref),
                ),
              ),
              if (playlists.isEmpty)
                Padding(
                  padding: const EdgeInsets.all(32),
                  child: Text(l10n.playlists_empty),
                ),
            ],
          );
        }
        final playlist = playlists[index - 1];
        // 只列 music library 找得到的曲目(來源檔已移除 / 尚未掃描到的
        // 略過),與詳頁實際顯示的清單一致。
        // 「書籤」列的是逐個書籤(同一首曲目可有多個),數量也是書籤個數。
        final titles = playlist.isRecentlyPlayed
            ? [
                for (final item in ref.watch(recentlyPlayedProvider))
                  item.track.title,
              ]
            : playlist.isBookmarks
            ? [
                for (final item in ref.watch(outputBookmarkItemsProvider))
                  item.track.title,
              ]
            : [
                for (final track in ref.watch(
                  playlistTracksProvider(playlist.id),
                ))
                  track.title,
              ];
        final scheme = Theme.of(context).colorScheme;
        return PlaylistCard(
          key: ValueKey(playlist.id),
          name: playlistDisplayName(playlist, l10n),
          count: titles.length,
          previewTitles: titles,
          // 「書籤」不是曲目,沒有書籤時不套用「沒有歌曲」的說明。
          emptyLabel: playlist.isBookmarks
              ? null
              : l10n.playlist_track_count(0),
          icon: playlistTypeIcon(playlist, scheme),
          onRename: playlist.isSystem
              ? null
              : () => _rename(context, ref, playlist),
          onDelete: playlist.isSystem
              ? null
              : () => _delete(context, ref, playlist),
          // 長按開操作表單(重新命名 / 刪除);系統清單不能改,不開。
          onLongPress: playlist.isSystem
              ? null
              : () => showPlaylistActionsSheet(
                  context,
                  name: playlistDisplayName(playlist, l10n),
                  onRename: () => _rename(context, ref, playlist),
                  onDelete: () => _delete(context, ref, playlist),
                ),
          onTap: () => context.push('/library/playlists/${playlist.id}'),
        );
      },
    );
  }
}
