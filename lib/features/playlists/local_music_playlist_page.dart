import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:just_audio/just_audio.dart';
import 'package:just_audio_background/just_audio_background.dart';
import 'package:seek_player/core/analytics/analytics_events.dart';
import 'package:seek_player/core/analytics/analytics_reporter.dart';
import 'package:seek_player/core/audio/audio_player_service.dart';
import 'package:seek_player/core/permissions/permission_service.dart';
import 'package:seek_player/features/music_list/models/track.dart';
import 'package:seek_player/features/music_list/providers/music_library.dart';
import 'package:seek_player/features/music_list/widgets/track_actions_sheet.dart';
import 'package:seek_player/features/player/providers/playback_controller.dart';
import 'package:seek_player/features/playlists/models/track_folder.dart';
import 'package:seek_player/features/playlists/widgets/playlist_action_bar.dart';
import 'package:seek_player/features/playlists/widgets/playlist_play_controls.dart';
import 'package:seek_player/features/tools/models/track_sort.dart';
import 'package:seek_player/features/tools/providers/track_file_stats_provider.dart';
import 'package:seek_player/features/tools/providers/track_play_stats_provider.dart';
import 'package:seek_player/features/tools/widgets/track_search_field.dart';
import 'package:seek_player/features/tools/widgets/track_sort_sheet.dart';
import 'package:seek_player/gen/assets.gen.dart';
import 'package:seek_player/l10n/app_localizations.dart';
import 'package:seek_player/shared/widgets/app_logo_leading.dart';
import 'package:seek_player/shared/widgets/empty_state_view.dart';
import 'package:seek_player/shared/widgets/more_menu_button.dart';
import 'package:seek_player/shared/widgets/svg_icon.dart';
import 'package:seek_player/shared/widgets/track_list_tile.dart';

/// 「媒體庫」分頁的本地音樂區塊:內容即裝置音樂庫全部曲目,不落地 Isar、不參與
/// 同步,直接由 music library 衍生。唯讀 — 不可新增 / 移除 / 手動調整順序,
/// 僅能重新掃描、搜尋、排序、播放全部、逐首播放與開啟曲目
/// 操作選單(加入清單、檢視資訊)。
///
/// 帶 [folderPath] 時為「媒體庫 › 資料夾」點進來的單一資料夾頁:只列該目錄的
/// 曲目,頂欄顯示資料夾名稱與返回鍵。
class LocalMusicPlaylistPage extends ConsumerStatefulWidget {
  const LocalMusicPlaylistPage({super.key, this.header, this.folderPath});

  /// 頂欄下方的區塊切換列(見 LibraryPage);搜尋中隱藏。
  final Widget? header;

  /// 只顯示此目錄下的曲目;null 為全部曲目(媒體庫分頁根頁)。
  final String? folderPath;

  @override
  ConsumerState<LocalMusicPlaylistPage> createState() =>
      _LocalMusicPlaylistPageState();
}

class _LocalMusicPlaylistPageState
    extends ConsumerState<LocalMusicPlaylistPage> {
  bool _scanning = false;

  var _sort = const TrackSort();
  var _searching = false;
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // 資料夾頁由資料夾列表進入,音樂庫已掃描過,不需自動重掃。
    if (widget.folderPath != null) return;
    WidgetsBinding.instance.addPostFrameCallback((_) => _autoRescanIfEmpty());
  }

  /// 進入本頁時,若首次載入後音樂庫為空(多半是尚未授權,build 不主動
  /// 彈權限),自動走一次「請求權限 → 重新掃描」。
  Future<void> _autoRescanIfEmpty() async {
    final List<Track> tracks;
    try {
      tracks = await ref.read(musicLibraryProvider.future);
    } catch (_) {
      return;
    }
    if (tracks.isEmpty && mounted && !_scanning) await _rescan();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  /// 確保權限後重新掃描裝置音樂庫。
  Future<void> _rescan() async {
    final granted = await permissionService.ensureAudioPermission(context);
    if (!granted || !mounted) return;

    setState(() => _scanning = true);
    try {
      await ref.read(musicLibraryProvider.notifier).refresh();
    } finally {
      if (mounted) setState(() => _scanning = false);
    }
  }

  /// 使用者手動重新掃描(工具列 / 空狀態按鈕);自動重掃不經這裡、不記事件。
  void _onRescanPressed() {
    logAnalyticsAction(LibraryAction.rescan);
    _rescan();
  }

  Future<void> _editSort() async {
    final sort = await showTrackSortSheet(context, current: _sort);
    if (sort == null) return;
    logAnalyticsAction(LibraryAction.changeSort, option: sort.field);
    if (mounted) setState(() => _sort = sort);
  }

  void _toggleSearch() => setState(() {
    _searching = !_searching;
    if (!_searching) {
      // 離開搜尋時才記(不送搜尋字),避免每次輸入都記一筆。
      if (_searchController.text.trim().isNotEmpty) {
        logAnalyticsAction(LibraryAction.search);
      }
      _searchController.clear();
    }
  });

  /// 僅在本分頁可見(IndexedStack 中非作用分頁的 TickerMode 為關)、
  /// 本頁在最上層且正在搜尋時處理返回;其餘交回預設行為。
  Future<bool> _onBackButtonPressed() async {
    final visible =
        TickerMode.valuesOf(context).enabled &&
        (ModalRoute.of(context)?.isCurrent ?? true);
    if (!_searching || !visible) return false;
    _toggleSearch();
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final library = ref.watch(musicLibraryProvider);
    final folderPath = widget.folderPath;
    final allTracks = library.valueOrNull ?? const <Track>[];
    final tracks = folderPath == null
        ? allTracks
        : [
            for (final t in allTracks)
              if (TrackFolder.dirOf(t.filePath) == folderPath) t,
          ];
    // 掃描中(首次載入、匯入後或手動重新掃描)且清單為空時,中央改顯示
    // loading,不顯示空狀態與重新掃描按鈕。
    final scanning = _scanning || library.isLoading;
    final stats = ref.watch(trackFileStatsProvider).valueOrNull ?? const {};
    final plays = ref.watch(trackPlayStatsProvider);
    final query = _searchController.text.trim().toLowerCase();
    final visibleTracks = _sort.apply(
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
    final scheme = Theme.of(context).colorScheme;

    final systemButtonStyle = TextButton.styleFrom(
      backgroundColor: scheme.primaryContainer,
      foregroundColor: scheme.onPrimaryContainer,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    );

    // 搜尋中按返回只關閉搜尋、回到原本的頂欄。本頁是分頁根頁,
    // go_router 在分頁 navigator 無頁可退時直接交給 root navigator,
    // 不會經過本頁的 PopScope,因此改由 BackButtonListener 攔截。
    return BackButtonListener(
      onBackButtonPressed: _onBackButtonPressed,
      child: Scaffold(
        appBar: AppBar(
          // 分頁根頁沒有返回鍵,左側改放 app 圖示;搜尋中改為返回,
          // 按下關閉搜尋。
          leading: _searching
              ? BackButton(onPressed: _toggleSearch)
              : folderPath != null
              ? null
              : const AppLogoLeading(),
          // 搜尋欄緊鄰返回鍵:返回鍵縮到最小點擊尺寸 48(預設 56 會在
          // 箭頭右側多出空白),並取消標題間距。
          leadingWidth: _searching ? 48 : null,
          titleSpacing: _searching ? 0 : null,
          title: _searching
              ? TrackSearchField(
                  controller: _searchController,
                  onChanged: (_) => setState(() {}),
                )
              : Text(
                  folderPath == null
                      ? l10n.tab_library
                      : _folderName(folderPath),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
          actions: [
            if (_searching)
              // 搜尋欄右側留白,不貼齊螢幕邊緣。
              const SizedBox(width: 16)
            else
              MoreMenuButton(
                entries: [
                  // 清單為空時沒有東西可搜尋 / 排序;重新掃描一律提供。
                  if (tracks.isNotEmpty) ...[
                    MoreMenuEntry(
                      icon: SvgIcon(Assets.icon.search),
                      label: l10n.music_search,
                      onSelected: _toggleSearch,
                    ),
                    MoreMenuEntry(
                      icon: const Icon(Icons.sort),
                      label: l10n.tools_sort_by,
                      onSelected: _editSort,
                    ),
                  ],
                  MoreMenuEntry(
                    icon: const Icon(Icons.refresh),
                    label: l10n.music_rescan,
                    enabled: !_scanning,
                    onSelected: _onRescanPressed,
                  ),
                ],
              ),
          ],
        ),
        body: Column(
          children: [
            if (!_searching && widget.header != null) widget.header!,
            // 手動重新掃描且已有曲目時,以細進度條提示掃描中(清單為空時
            // 中央改顯示 loading)。
            if (_scanning && tracks.isNotEmpty)
              const LinearProgressIndicator(minHeight: 2),
            // 搜尋無結果時不顯示隨機 / 播放,整列不佔空間;
            // 只播目前搜尋出的曲目。
            PlaylistActionBar(
              actions: const [],
              trailing: visibleTracks.isEmpty
                  ? null
                  : PlaylistPlayControls(
                      tracks: visibleTracks,
                      source: AnalyticsSource.local,
                    ),
            ),
            Expanded(
              child: tracks.isEmpty && scanning
                  ? const Center(child: CircularProgressIndicator())
                  : tracks.isEmpty
                  ? EmptyStateView(
                      message: l10n.music_empty,
                      action: _rescanButton(systemButtonStyle, l10n),
                    )
                  : visibleTracks.isEmpty
                  ? Center(child: Text(l10n.playlist_search_no_result))
                  : _buildTrackList(visibleTracks),
            ),
          ],
        ),
      ),
    );
  }

  /// 資料夾頁頂欄顯示的名稱:目錄的最後一段。
  static String _folderName(String path) =>
      path.isEmpty ? '/' : path.substring(path.lastIndexOf('/') + 1);

  /// 空狀態的重新掃描按鈕;掃描中整個空狀態會換成中央 loading,
  /// 因此這裡不需處理掃描中的狀態。
  Widget _rescanButton(ButtonStyle style, AppLocalizations l10n) {
    return TextButton.icon(
      style: style,
      onPressed: _onRescanPressed,
      icon: const Icon(Icons.refresh),
      label: Text(l10n.music_rescan),
    );
  }

  Widget _buildTrackList(List<Track> tracks) {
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
                  LibraryAction.playTrack,
                  source: AnalyticsSource.local,
                );
                ref
                    .read(playbackControllerProvider)
                    .playTracksAt(tracks, index);
              },
              onLongPress: () => showTrackActionsSheet(context, ref, track),
            );
          },
        );
      },
    );
  }
}
