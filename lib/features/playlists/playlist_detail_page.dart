import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:seek_player/features/bookmarks/output_bookmarks_page.dart';
import 'package:seek_player/core/analytics/analytics_events.dart';
import 'package:seek_player/core/analytics/analytics_reporter.dart';
import 'package:seek_player/features/playlists/models/playlist_display_name.dart';
import 'package:seek_player/features/playlists/playlist_add_tracks_page.dart';
import 'package:seek_player/features/playlists/providers/playlist_info_provider.dart';
import 'package:seek_player/features/playlists/providers/playlist_sorted_tracks_provider.dart';
import 'package:seek_player/features/playlists/providers/playlists_provider.dart';
import 'package:seek_player/features/playlists/models/playlist_entity.dart';
import 'package:seek_player/features/playlists/services/playlist_repository.dart';
import 'package:seek_player/shared/widgets/dialog_action_button.dart';
import 'package:seek_player/shared/widgets/more_menu_button.dart';
import 'package:seek_player/features/library/widgets/library_sort_button.dart';
import 'package:seek_player/features/playlists/widgets/playlist_delete_dialog.dart';
import 'package:seek_player/features/playlists/widgets/playlist_detail_track_list.dart';
import 'package:seek_player/features/tools/models/track_sort.dart';
import 'package:seek_player/features/tools/widgets/track_sort_sheet.dart';
import 'package:seek_player/gen/assets.gen.dart';
import 'package:seek_player/l10n/app_localizations.dart';

/// 單一播放清單內容:頂端靠左為清單名稱,右側為排序按鈕與更多選單(新增 /
/// 編輯 / 刪除播放清單;最近播放為清空,不可排序),清單有沒有曲目都一樣;
/// 其下為曲目清單。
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

  /// 清單記下的排序(每個清單各自一份,隨播放清單同步);沒有紀錄或是
  /// 「最近播放」(固定依播放時間)時維持清單順序。
  TrackSort _sortOf(PlaylistEntity? playlist) =>
      playlist == null || playlist.isRecentlyPlayed
      ? const TrackSort(field: TrackSortField.custom)
      : playlist.sort;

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

  /// 使用者主動點「新增歌曲」(頂欄選單或清單最後一列):往上展開挑選曲目頁。
  void _onAddTracksPressed() {
    logAnalyticsAction(PlaylistAction.openAddTracks);
    _openAddTracks();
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

  /// 確認後刪除整份播放清單(不動清單裡的歌曲)並離開本頁。
  Future<void> _deletePlaylist() async {
    final confirmed = await showPlaylistDeleteDialog(context);
    if (!confirmed || !mounted) return;
    logAnalyticsAction(PlaylistAction.delete);
    // 先離開再刪:避免清單消失後本頁短暫以 fallback 標題重建。
    final repository = ref.read(playlistRepositoryProvider);
    Navigator.of(context).pop();
    await repository.delete(playlistId);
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
    return Scaffold(
      appBar: AppBar(
        title: Text(title, maxLines: 1, overflow: TextOverflow.ellipsis),
        actions: [
          // 清單有沒有曲目都顯示;「最近播放」固定依播放時間,不可排序。
          if (!isRecentlyPlayed) LibrarySortButton(onPressed: _editSort),
          // 沒有選項時(例如「有歌詞」)更多按鈕自動隱藏。
          MoreMenuButton(
            title: title,
            entries: _menuEntries(
              l10n,
              hasTracks: hasTracks,
              isRecentlyPlayed: isRecentlyPlayed,
              isWithLyrics: isWithLyrics,
              // 系統清單(最愛 / 最近播放 / 有歌詞 / 書籤)不可刪除。
              deletable:
                  info != null &&
                  !info.isFavorites &&
                  !isRecentlyPlayed &&
                  !isWithLyrics,
            ),
          ),
        ],
      ),
      body: PlaylistDetailTrackList(
        playlistId: playlistId,
        isRecentlyPlayed: isRecentlyPlayed,
        removable: !isWithLyrics,
        // 最近播放 / 有歌詞不可增加項目,不顯示清單底部的「新增歌曲」列。
        onAddTracks: isRecentlyPlayed || isWithLyrics
            ? null
            : _onAddTracksPressed,
      ),
    );
  }

  /// 頂欄更多按鈕底部表單的選項(排序以外的操作)。
  List<MoreMenuEntry> _menuEntries(
    AppLocalizations l10n, {
    required bool hasTracks,
    required bool isRecentlyPlayed,
    required bool isWithLyrics,
    required bool deletable,
  }) => [
    // 「最近播放」只能整份清空;清單為空時沒有東西可清,選項停用但按鈕仍在。
    if (isRecentlyPlayed) ...[
      MoreMenuEntry(
        icon: Icons.delete_sweep_rounded,
        label: l10n.playlist_clear_recently_played,
        onSelected: _clearRecentlyPlayed,
        enabled: hasTracks,
      ),
    ]
    // 「有歌詞」的內容由歌詞自動決定,不可增加項目 / 編輯。
    else if (!isWithLyrics) ...[
      // 新增往上展開挑選曲目頁。
      MoreMenuEntry(
        icon: Icons.add_circle_outline_rounded,
        label: l10n.playlist_add_tracks,
        onSelected: _onAddTracksPressed,
      ),
      // 往上展開同一張挑選曲目頁,調整已加入曲目的順序;清單為空時不顯示。
      if (hasTracks)
        MoreMenuEntry(
          icon: Icons.edit_rounded,
          label: l10n.playlist_edit,
          onSelected: () {
            logAnalyticsAction(PlaylistAction.openEditTracks);
            showPlaylistAddTracksPage(context, playlistId, reorderable: true);
          },
        ),
    ],
    // 使用者自建的清單可整份刪除(先確認),刪除後離開本頁。
    if (deletable)
      MoreMenuEntry(
        svgIcon: Assets.icon.trash,
        label: l10n.playlist_delete,
        destructive: true,
        onSelected: _deletePlaylist,
      ),
  ];
}
