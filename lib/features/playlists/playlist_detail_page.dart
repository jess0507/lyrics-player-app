import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:seek_player/features/bookmarks/output_bookmarks_page.dart';
import 'package:seek_player/core/analytics/analytics_events.dart';
import 'package:seek_player/core/analytics/analytics_reporter.dart';
import 'package:seek_player/features/playlists/models/playlist_display_name.dart';
import 'package:seek_player/features/playlists/playlist_add_tracks_page.dart';
import 'package:seek_player/features/playlists/providers/playlist_detail_query_provider.dart';
import 'package:seek_player/features/playlists/providers/playlist_info_provider.dart';
import 'package:seek_player/features/playlists/providers/playlist_sorted_tracks_provider.dart';
import 'package:seek_player/features/playlists/providers/playlists_provider.dart';
import 'package:seek_player/features/playlists/models/playlist_entity.dart';
import 'package:seek_player/features/playlists/services/playlist_repository.dart';
import 'package:seek_player/shared/widgets/dialog_action_button.dart';
import 'package:seek_player/shared/widgets/more_menu_button.dart';
import 'package:seek_player/features/playlists/widgets/playlist_detail_track_list.dart';
import 'package:seek_player/features/tools/models/track_sort.dart';
import 'package:seek_player/features/tools/widgets/track_search_field.dart';
import 'package:seek_player/features/tools/widgets/track_sort_sheet.dart';
import 'package:seek_player/gen/assets.gen.dart';
import 'package:seek_player/l10n/app_localizations.dart';
import 'package:seek_player/shared/widgets/svg_icon.dart';

/// 單一播放清單內容:頂端靠左為清單名稱,右側更多選單為搜尋 / 新增 / 編輯 /
/// 排序(最近播放為搜尋 / 清空);其下為曲目清單。
class PlaylistDetailPage extends ConsumerStatefulWidget {
  const PlaylistDetailPage({
    super.key,
    required this.playlistId,
    this.openAddTracksOnOpen = false,
  });

  /// 路由 query 參數名:值為 `1` 時進頁後自動開「增加項目」頁
  /// (見 [openAddTracksOnOpen])。
  static const addTracksQuery = 'addTracks';

  final int playlistId;

  /// 進頁(轉場結束)後自動疊上「增加項目」頁,只觸發一次。用於新增播放
  /// 清單命名完成後,讓使用者直接挑選曲目,返回即回到本頁。
  final bool openAddTracksOnOpen;

  @override
  ConsumerState<PlaylistDetailPage> createState() => _PlaylistDetailPageState();
}

class _PlaylistDetailPageState extends ConsumerState<PlaylistDetailPage> {
  int get playlistId => widget.playlistId;

  /// 事件來源:最近播放與一般清單共用本頁,以 source 區分。
  AnalyticsSource get _analyticsSource {
    final isRecent =
        ref.read(playlistInfoProvider(playlistId))?.isRecentlyPlayed ?? false;
    return isRecent
        ? AnalyticsSource.recentlyPlayed
        : AnalyticsSource.playlistDetail;
  }

  /// 清單記下的排序(每個清單各自一份,隨播放清單同步);沒有紀錄或是
  /// 「最近播放」(固定依播放時間)時維持清單順序。
  TrackSort _sortOf(PlaylistEntity? playlist) =>
      playlist == null || playlist.isRecentlyPlayed
      ? const TrackSort(field: TrackSortField.custom)
      : playlist.sort;
  var _searching = false;
  final _searchController = TextEditingController();

  /// [PlaylistDetailPage.openAddTracksOnOpen] 是否已處理過(rebuild /
  /// 從增加項目頁返回都不再開)。
  var _addTracksHandled = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!widget.openAddTracksOnOpen || _addTracksHandled) return;
    _addTracksHandled = true;
    // 等本頁轉場結束再疊上去,避免兩段滑入動畫重疊。
    final animation = ModalRoute.of(context)?.animation;
    if (animation == null || animation.isCompleted) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _openAddTracks());
      return;
    }
    void listener(AnimationStatus status) {
      if (status != AnimationStatus.completed) return;
      animation.removeStatusListener(listener);
      _openAddTracks();
    }

    animation.addStatusListener(listener);
  }

  void _openAddTracks() {
    if (!mounted) return;
    showPlaylistAddTracksPage(context, playlistId);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _editSort() async {
    final sort = await showTrackSortSheet(
      context,
      current: _sortOf(
        (ref.read(playlistsProvider).valueOrNull ?? const [])
            .where((p) => p.id == playlistId)
            .firstOrNull,
      ),
      fields: TrackSortField.forPlaylist,
    );
    if (sort == null) return;
    logAnalyticsAction(
      PlaylistAction.changeSort,
      source: AnalyticsSource.playlistDetail,
      option: sort.field,
    );
    await ref.read(playlistRepositoryProvider).setSort(playlistId, sort);
  }

  void _toggleSearch() => setState(() {
    _searching = !_searching;
    if (!_searching) {
      // 離開搜尋時才記(不送搜尋字)。
      if (_searchController.text.trim().isNotEmpty) {
        logAnalyticsAction(PlaylistAction.search, source: _analyticsSource);
      }
      _searchController.clear();
      _setQuery('');
    }
  });

  /// 頁內搜尋字放在 provider:過濾在 playlistVisibleTracksProvider 做,
  /// 輸入時只有內容區重建。
  void _setQuery(String value) =>
      ref.read(playlistDetailQueryProvider(playlistId).notifier).state = value;

  Future<void> _clearRecentlyPlayed() async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.playlist_clear_recently_played),
        content: Text(l10n.playlist_clear_recently_played_confirm),
        actions: [
          DialogActionButton(
            label: l10n.common_cancel,
            onPressed: () => Navigator.of(context).pop(false),
            tone: DialogActionTone.neutral,
          ),
          DialogActionButton(
            label: l10n.common_confirm,
            onPressed: () => Navigator.of(context).pop(true),
            tone: DialogActionTone.destructive,
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    logAnalyticsAction(PlaylistAction.clearRecentlyPlayed);
    await ref.read(playlistRepositoryProvider).clearRecentlyPlayed();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    // 只看名稱與類型:加入 / 移除曲目、換歌記最近播放等變動不重建頂欄。
    final info = ref.watch(playlistInfoProvider(playlistId));

    // 「書籤」清單列的是逐個書籤(時間點、註記),直接用書籤頁。
    if (info?.isBookmarks ?? false) return const OutputBookmarksPage();

    final title = info == null
        ? l10n.tab_playlists
        : playlistInfoDisplayName(info, l10n);

    // 「最近播放」是系統清單:不可增加項目 / 拖曳排序 / 逐首移除,只能整份
    // 清除,也不提供排序(固定依播放時間);操作列只有清空與搜尋。
    final isRecentlyPlayed = info?.isRecentlyPlayed ?? false;
    // 「有歌詞」的內容由歌詞自動決定:不可增加項目 / 編輯 / 逐首移除,
    // 但可以搜尋與排序。
    final isWithLyrics = info?.isWithLyrics ?? false;

    // 頂欄選單只需要知道清單是否為空;曲目清單本身由內容區訂閱。
    final hasTracks = ref.watch(
      playlistSortedTracksProvider(playlistId).select((t) => t.isNotEmpty),
    );
    return PopScope(
      // 搜尋中按返回只關閉搜尋、回到原本的頂欄,不離開本頁。
      canPop: !_searching,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _toggleSearch();
      },
      child: Scaffold(
        appBar: AppBar(
          // 搜尋中的返回只關閉搜尋,不離開本頁。
          leading: _searching ? BackButton(onPressed: _toggleSearch) : null,
          // 搜尋欄緊鄰返回鍵:返回鍵縮到最小點擊尺寸 48(預設 56 會在
          // 箭頭右側多出空白),並取消標題間距。
          leadingWidth: _searching ? 48 : null,
          titleSpacing: _searching ? 0 : null,
          // 清單名稱放頂欄靠左;搜尋中改放搜尋欄。
          title: _searching
              ? TrackSearchField(
                  controller: _searchController,
                  onChanged: _setQuery,
                )
              : Text(title, maxLines: 1, overflow: TextOverflow.ellipsis),
          actions: [
            if (_searching)
              // 搜尋欄右側留白,不貼齊螢幕邊緣。
              const SizedBox(width: 16)
            else
              MoreMenuButton(
                entries: _menuEntries(
                  l10n,
                  hasTracks: hasTracks,
                  isRecentlyPlayed: isRecentlyPlayed,
                  isWithLyrics: isWithLyrics,
                ),
              ),
          ],
        ),
        body: PlaylistDetailTrackList(
          playlistId: playlistId,
          isRecentlyPlayed: isRecentlyPlayed,
          removable: !isWithLyrics,
        ),
      ),
    );
  }

  /// 頂欄更多選單的選項。
  List<MoreMenuEntry> _menuEntries(
    AppLocalizations l10n, {
    required bool hasTracks,
    required bool isRecentlyPlayed,
    required bool isWithLyrics,
  }) => [
    // 搜尋排第一;清單為空時沒有東西可搜尋。
    if (hasTracks)
      MoreMenuEntry(
        icon: SvgIcon(Assets.icon.search),
        label: l10n.music_search,
        onSelected: _toggleSearch,
      ),
    // 新增往上展開挑選曲目頁;最近播放 / 有歌詞不可增加項目。
    if (!isRecentlyPlayed && !isWithLyrics)
      MoreMenuEntry(
        icon: const Icon(Icons.add),
        label: l10n.playlist_add_item,
        onSelected: () {
          logAnalyticsAction(PlaylistAction.openAddTracks);
          showPlaylistAddTracksPage(context, playlistId);
        },
      ),
    // 清單為空時沒有東西可編輯 / 排序 / 清空,不顯示。
    if (hasTracks) ...[
      if (isRecentlyPlayed)
        MoreMenuEntry(
          icon: const Icon(Icons.delete_sweep_outlined),
          label: l10n.playlist_clear_recently_played,
          onSelected: _clearRecentlyPlayed,
        )
      else ...[
        // 往上展開同一張挑選曲目頁,調整已加入曲目的順序。
        if (!isWithLyrics)
          MoreMenuEntry(
            icon: const Icon(Icons.edit),
            label: l10n.playlist_edit,
            onSelected: () {
              logAnalyticsAction(PlaylistAction.openEditTracks);
              showPlaylistAddTracksPage(context, playlistId, reorderable: true);
            },
          ),
        MoreMenuEntry(
          icon: const Icon(Icons.sort),
          label: l10n.tools_sort_by,
          onSelected: _editSort,
        ),
      ],
    ],
  ];
}
