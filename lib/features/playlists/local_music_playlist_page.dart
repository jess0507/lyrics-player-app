import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:just_audio/just_audio.dart';
import 'package:just_audio_background/just_audio_background.dart';
import 'package:seek_player/core/analytics/analytics_events.dart';
import 'package:seek_player/core/analytics/analytics_reporter.dart';
import 'package:seek_player/core/audio/audio_player_service.dart';
import 'package:seek_player/core/permissions/permission_service.dart';
import 'package:seek_player/features/library/providers/folder_last_played_controller.dart';
import 'package:seek_player/features/library/providers/local_music_sort_controller.dart';
import 'package:seek_player/features/library/widgets/library_sort_button.dart';
import 'package:seek_player/features/music_list/models/track.dart';
import 'package:seek_player/features/music_list/providers/music_library.dart';
import 'package:seek_player/features/music_list/widgets/track_actions_sheet.dart';
import 'package:seek_player/features/player/providers/playback_controller.dart';
import 'package:seek_player/features/playlists/models/track_folder.dart';
import 'package:seek_player/features/playlists/playlist_search_page.dart';
import 'package:seek_player/features/tools/providers/track_file_stats_provider.dart';
import 'package:seek_player/features/tools/providers/track_play_stats_provider.dart';
import 'package:seek_player/features/tools/widgets/track_sort_sheet.dart';
import 'package:seek_player/gen/assets.gen.dart';
import 'package:seek_player/l10n/app_localizations.dart';
import 'package:seek_player/shared/widgets/app_logo_leading.dart';
import 'package:seek_player/shared/widgets/app_name_title.dart';
import 'package:seek_player/shared/widgets/empty_state_view.dart';
import 'package:seek_player/shared/widgets/rescan_button.dart';
import 'package:seek_player/shared/widgets/svg_icon.dart';
import 'package:seek_player/shared/widgets/track_list_tile.dart';

/// 「媒體庫」分頁的本地音樂區塊:內容即裝置音樂庫全部曲目,不落地 Isar、不參與
/// 同步,直接由 music library 衍生。唯讀 — 不可新增 / 移除 / 手動調整順序,
/// 僅能下拉重新掃描、排序、逐首播放與開啟曲目操作選單(加入清單、檢視資訊)。
/// 排序會記在本機,全部曲目與每個資料夾各記各的(見 localMusicSortProvider)。
/// 根頁不放搜尋:搜尋整個音樂庫由底部導覽的「搜尋」分頁負責;
/// 排序按鈕放在區塊切換列(tag 列)的最右側。
///
/// 帶 [folderPath] 時為「媒體庫 › 資料夾」點進來的單一資料夾頁:只列該目錄的
/// 曲目,頂欄顯示資料夾名稱與返回鍵,並可搜尋該資料夾(開啟搜尋頁)、排序。
class LocalMusicPlaylistPage extends ConsumerStatefulWidget {
  const LocalMusicPlaylistPage({
    super.key,
    this.headerBuilder,
    this.appBarBuilder,
    this.folderPath,
  });

  /// 頂欄下方的區塊切換列(見 LibraryPage);trailing 是要放在該列最右側的
  /// 動作按鈕。有切換列時排序按鈕放在那裡,不放頂欄。
  final Widget Function({Widget? trailing})? headerBuilder;

  /// 包住頂欄的包裝(見 LibraryPage):左右滑動切換區塊時讓頂欄留在原位。
  final PreferredSizeWidget Function(AppBar appBar)? appBarBuilder;

  /// 只顯示此目錄下的曲目;null 為全部曲目(媒體庫分頁根頁)。
  final String? folderPath;

  @override
  ConsumerState<LocalMusicPlaylistPage> createState() =>
      _LocalMusicPlaylistPageState();
}

class _LocalMusicPlaylistPageState
    extends ConsumerState<LocalMusicPlaylistPage> {
  bool _scanning = false;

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

  /// 使用者手動重新掃描(下拉清單 / 空狀態按鈕);自動重掃不經這裡、不記事件。
  /// 回傳的 Future 在掃描結束時完成,下拉的 RefreshIndicator 據此收起。
  Future<void> _onRescanPressed() {
    logAnalyticsAction(LibraryAction.rescan);
    return _rescan();
  }

  Future<void> _editSort() async {
    // 排序依清單各自記錄:全部曲目一份、每個資料夾各一份。
    final provider = localMusicSortProvider(widget.folderPath);
    final sort = await showTrackSortSheet(context, current: ref.read(provider));
    if (sort == null) return;
    logAnalyticsAction(LibraryAction.changeSort, option: sort.field);
    ref.read(provider.notifier).set(sort);
  }

  /// 開啟搜尋頁,只搜尋 [folderPath] 這個資料夾。
  void _openFolderSearch(String folderPath) {
    context.push(
      Uri(
        path: '/library/search',
        queryParameters: {PlaylistSearchPage.folderQuery: folderPath},
      ).toString(),
    );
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
    final sort = ref.watch(localMusicSortProvider(folderPath));
    final visibleTracks = sort.apply(tracks, stats, plays);
    final headerBuilder = widget.headerBuilder;
    final sortButton = LibrarySortButton(onPressed: _editSort);

    final appBar = AppBar(
      // 分頁根頁沒有返回鍵,左側改放 app 圖示。
      leading: folderPath != null ? null : const AppLogoLeading(),
      // 根頁顯示 app 名稱;資料夾頁顯示資料夾名稱。
      title: folderPath == null
          ? const AppNameTitle()
          : Text(
              _folderName(folderPath),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
      actions: [
        // 清單為空時沒有東西可搜尋。重新掃描改由下拉清單觸發,
        // 頂欄不再放更多選單。
        // 根頁的搜尋交給底部導覽的「搜尋」分頁,只有資料夾頁保留資料夾內搜尋。
        if (tracks.isNotEmpty && folderPath != null)
          IconButton(
            tooltip: l10n.music_search,
            icon: SvgIcon(Assets.icon.search),
            onPressed: () => _openFolderSearch(folderPath),
          ),
        // 有區塊切換列時排序按鈕放在該列最右側(固定顯示,切換區塊時不變動),
        // 否則留在頂欄,清單為空時沒有東西可排序就不放。
        if (headerBuilder == null && tracks.isNotEmpty) sortButton,
      ],
    );
    return Scaffold(
      appBar: widget.appBarBuilder?.call(appBar) ?? appBar,
      body: Column(
        children: [
          ?headerBuilder?.call(trailing: sortButton),
          Expanded(
            child: tracks.isEmpty && scanning
                ? const Center(child: CircularProgressIndicator())
                : tracks.isEmpty
                ? EmptyStateView(
                    message: l10n.music_empty,
                    action: RescanButton(onPressed: _onRescanPressed),
                  )
                : _buildTrackList(visibleTracks),
          ),
        ],
      ),
    );
  }

  /// 資料夾頁頂欄顯示的名稱:目錄的最後一段。
  static String _folderName(String path) =>
      path.isEmpty ? '/' : path.substring(path.lastIndexOf('/') + 1);

  Widget _buildTrackList(List<Track> tracks) {
    final audio = ref.watch(audioPlayerServiceProvider);
    return StreamBuilder<SequenceState?>(
      stream: audio.player.sequenceStateStream,
      builder: (context, snapshot) {
        final tag = snapshot.data?.currentSource?.tag;
        final currentId = tag is MediaItem ? tag.id : null;
        // 下拉清單重新掃描;掃描期間由 RefreshIndicator 的轉圈提示進度。
        return RefreshIndicator(
          onRefresh: _onRescanPressed,
          child: ListView.builder(
            // 曲目少到不滿一頁時也要能下拉。
            physics: const AlwaysScrollableScrollPhysics(),
            // 內容會延伸到半透明的底部導覽列後方,底部補上其高度,最後一列才不會被蓋住。
            padding: EdgeInsets.only(
              top: 4,
              bottom: 16 + MediaQuery.paddingOf(context).bottom,
            ),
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
                  // 資料夾頁:記下「剛從這個資料夾播放了曲目」。
                  if (widget.folderPath case final path?) {
                    ref
                        .read(folderLastPlayedProvider.notifier)
                        .markPlayed(path);
                  }
                  ref
                      .read(playbackControllerProvider)
                      .playTracksAt(tracks, index);
                },
                onLongPress: () => showTrackActionsSheet(context, ref, track),
              );
            },
          ),
        );
      },
    );
  }
}
