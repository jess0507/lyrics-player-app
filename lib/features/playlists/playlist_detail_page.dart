import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:just_audio/just_audio.dart';
import 'package:just_audio_background/just_audio_background.dart';
import 'package:seek_player/features/bookmarks/output_bookmarks_page.dart';
import 'package:seek_player/core/analytics/analytics_events.dart';
import 'package:seek_player/core/analytics/analytics_reporter.dart';
import 'package:seek_player/core/audio/audio_player_service.dart';
import 'package:seek_player/features/music_list/models/track.dart';
import 'package:seek_player/features/player/providers/playback_controller.dart';
import 'package:seek_player/features/playlists/models/playlist_display_name.dart';
import 'package:seek_player/features/playlists/playlist_add_tracks_page.dart';
import 'package:seek_player/features/playlists/providers/playlist_tracks_provider.dart';
import 'package:seek_player/features/playlists/providers/playlists_provider.dart';
import 'package:seek_player/features/playlists/providers/recently_played_provider.dart';
import 'package:seek_player/features/playlists/models/playlist_entity.dart';
import 'package:seek_player/features/playlists/services/playlist_repository.dart';
import 'package:seek_player/shared/widgets/more_menu_button.dart';
import 'package:seek_player/features/playlists/widgets/playlist_track_actions_sheet.dart';
import 'package:seek_player/features/playlists/widgets/recently_played_track_list.dart';
import 'package:seek_player/features/tools/models/track_sort.dart';
import 'package:seek_player/features/tools/providers/track_file_stats_provider.dart';
import 'package:seek_player/features/tools/providers/track_play_stats_provider.dart';
import 'package:seek_player/features/tools/widgets/track_search_field.dart';
import 'package:seek_player/features/tools/widgets/track_sort_sheet.dart';
import 'package:seek_player/gen/assets.gen.dart';
import 'package:seek_player/l10n/app_localizations.dart';
import 'package:seek_player/shared/widgets/svg_icon.dart';
import 'package:seek_player/shared/widgets/track_list_tile.dart';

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
    final playlists = ref.read(playlistsProvider).valueOrNull ?? const [];
    final isRecent = playlists.any(
      (p) => p.id == playlistId && p.isRecentlyPlayed,
    );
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
    }
  });

  Future<void> _clearRecentlyPlayed() async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.playlist_clear_recently_played),
        content: Text(l10n.playlist_clear_recently_played_confirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.common_cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.common_confirm),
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
    final playlists = ref.watch(playlistsProvider).valueOrNull ?? const [];
    final playlist = playlists.where((p) => p.id == playlistId).firstOrNull;

    // 「書籤」清單列的是逐個書籤(時間點、註記),直接用書籤頁。
    if (playlist?.isBookmarks ?? false) return const OutputBookmarksPage();

    final title = playlist == null
        ? l10n.tab_playlists
        : playlistDisplayName(playlist, l10n);

    // 「最近播放」是系統清單:不可增加項目 / 拖曳排序 / 逐首移除,只能整份
    // 清除,也不提供排序(固定依播放時間);操作列只有清空與搜尋。
    final isRecentlyPlayed = playlist?.isRecentlyPlayed ?? false;
    // 「有歌詞」的內容由歌詞自動決定:不可增加項目 / 編輯 / 逐首移除,
    // 但可以搜尋與排序。
    final isWithLyrics = playlist?.isWithLyrics ?? false;
    final recentItems = isRecentlyPlayed
        ? ref.watch(recentlyPlayedProvider)
        : const <RecentlyPlayedItem>[];

    final tracks = isRecentlyPlayed
        ? [for (final item in recentItems) item.track]
        : ref.watch(playlistTracksProvider(playlistId));
    final stats = ref.watch(trackFileStatsProvider).valueOrNull ?? const {};
    final plays = ref.watch(trackPlayStatsProvider);
    final query = _searchController.text.trim().toLowerCase();
    final visibleTracks = _sortOf(playlist).apply(
      [
        for (final t in tracks)
          if (query.isEmpty ||
              t.title.toLowerCase().contains(query) ||
              (t.artist?.toLowerCase().contains(query) ?? false))
            t,
      ],
      stats,
      plays,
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
                  onChanged: (_) => setState(() {}),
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
                  tracks,
                  isRecentlyPlayed: isRecentlyPlayed,
                  isWithLyrics: isWithLyrics,
                ),
              ),
          ],
        ),
        body: Column(
          children: [
            Expanded(
              child: tracks.isEmpty
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(32),
                        child: Text(
                          l10n.playlist_empty,
                          textAlign: TextAlign.center,
                        ),
                      ),
                    )
                  : visibleTracks.isEmpty
                  ? Center(child: Text(l10n.playlist_search_no_result))
                  : isRecentlyPlayed
                  ? _buildRecentlyPlayedList(recentItems, visibleTracks)
                  : _buildTrackList(visibleTracks, removable: !isWithLyrics),
            ),
          ],
        ),
      ),
    );
  }

  /// 頂欄更多選單的選項。
  List<MoreMenuEntry> _menuEntries(
    AppLocalizations l10n,
    List<Track> tracks, {
    required bool isRecentlyPlayed,
    required bool isWithLyrics,
  }) => [
    // 搜尋排第一;清單為空時沒有東西可搜尋。
    if (tracks.isNotEmpty)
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
    if (tracks.isNotEmpty) ...[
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

  /// 最近播放:把篩選後的 [tracks] 對回播放紀錄,依播放時間新到舊、
  /// 按日期分組。
  Widget _buildRecentlyPlayedList(
    List<RecentlyPlayedItem> items,
    List<Track> tracks,
  ) {
    // 同曲重播會移到最前面,trackId 在最近播放中唯一。
    final byId = {for (final item in items) item.track.trackId: item};
    return RecentlyPlayedTrackList(
      items: [for (final t in tracks) byId[t.trackId]!],
      onPlay: () => ref.read(playlistRepositoryProvider).markPlayed(playlistId),
    );
  }

  /// [removable] 為 false 時,長按選單不提供「從清單移除」。
  Widget _buildTrackList(List<Track> tracks, {required bool removable}) {
    final audio = ref.watch(audioPlayerServiceProvider);

    return StreamBuilder<SequenceState?>(
      stream: audio.player.sequenceStateStream,
      builder: (context, snapshot) {
        final tag = snapshot.data?.currentSource?.tag;
        final currentId = tag is MediaItem ? tag.id : null;
        return ListView.builder(
          itemCount: tracks.length,
          itemBuilder: (context, index) {
            final track = tracks[index];
            return TrackListTile(
              key: ValueKey(track.trackId),
              track: track,
              audio: audio,
              isCurrent: track.trackId == currentId,
              onTap: () {
                logAnalyticsAction(
                  PlaylistAction.playTrack,
                  source: AnalyticsSource.playlistDetail,
                );
                ref.read(playlistRepositoryProvider).markPlayed(playlistId);
                ref
                    .read(playbackControllerProvider)
                    .playTracksAt(tracks, index);
              },
              onLongPress: () => showPlaylistTrackActionsSheet(
                context,
                ref,
                track,
                playlistId: removable ? playlistId : null,
              ),
            );
          },
        );
      },
    );
  }
}
