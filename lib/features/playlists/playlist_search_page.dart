import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:just_audio/just_audio.dart';
import 'package:just_audio_background/just_audio_background.dart';
import 'package:seek_player/core/analytics/analytics_events.dart';
import 'package:seek_player/core/analytics/analytics_reporter.dart';
import 'package:seek_player/core/audio/audio_player_service.dart';
import 'package:seek_player/features/bookmarks/providers/output_bookmark_items_provider.dart';
import 'package:seek_player/features/library/providers/folder_last_played_controller.dart';
import 'package:seek_player/features/music_list/models/track.dart';
import 'package:seek_player/features/player/providers/playback_controller.dart';
import 'package:seek_player/features/playlists/models/playlist_display_name.dart';
import 'package:seek_player/features/playlists/models/playlist_entity.dart';
import 'package:seek_player/features/playlists/models/playlist_search_scope.dart';
import 'package:seek_player/features/playlists/providers/playlist_search_query_provider.dart';
import 'package:seek_player/features/playlists/providers/playlist_search_results_provider.dart';
import 'package:seek_player/features/playlists/providers/playlist_tracks_provider.dart';
import 'package:seek_player/features/playlists/providers/playlists_provider.dart';
import 'package:seek_player/features/playlists/providers/recently_played_provider.dart';
import 'package:seek_player/features/playlists/providers/search_history_controller.dart';
import 'package:seek_player/features/playlists/services/playlist_repository.dart';
import 'package:seek_player/features/playlists/widgets/playlist_search_hint.dart';
import 'package:seek_player/features/playlists/widgets/playlist_search_result_card.dart';
import 'package:seek_player/features/playlists/widgets/playlist_search_section_header.dart';
import 'package:seek_player/features/playlists/widgets/playlist_type_icon.dart';
import 'package:seek_player/features/playlists/widgets/playlist_track_actions_sheet.dart';
import 'package:seek_player/features/playlists/widgets/search_history_section.dart';
import 'package:seek_player/features/playlists/widgets/search_lyrics_online_card.dart';
import 'package:seek_player/features/playlists/widgets/search_lyrics_online_results.dart';
import 'package:seek_player/features/tools/widgets/track_search_field.dart';
import 'package:seek_player/l10n/app_localizations.dart';
import 'package:seek_player/shared/widgets/track_list_tile.dart';

/// 曲目搜尋頁:輸入關鍵字後列出符合的曲目(標題或歌手),命中的片段標成主題色。
/// 從媒體庫進入、搜尋整個音樂庫時,另外列出名稱符合的播放清單。
/// [playlistId] 為 null 代表「本地音樂」虛擬清單,搜尋範圍是整個音樂庫;
/// 再帶 [folderPath] 時只搜尋該資料夾(由媒體庫的資料夾頁進入)。
/// [isTabRoot] 為 true 時是底部導覽的「搜尋」分頁根頁:沒有返回鍵;
/// 分頁常駐不會重建,所以每次切回這個分頁都重新聚焦搜尋欄、彈出鍵盤。
class PlaylistSearchPage extends ConsumerStatefulWidget {
  const PlaylistSearchPage({
    super.key,
    required this.playlistId,
    this.folderPath,
    this.isTabRoot = false,
  });

  final int? playlistId;

  /// 只搜尋此目錄下的曲目;null 不限資料夾。
  final String? folderPath;

  /// 是否為底部導覽「搜尋」分頁的根頁。
  final bool isTabRoot;

  /// 底部導覽「搜尋」分頁的路由。
  static const searchTabPath = '/search';

  /// 路由上帶資料夾路徑的 query 參數名(`/library/search?folder=...`)。
  static const folderQuery = 'folder';

  @override
  ConsumerState<PlaylistSearchPage> createState() => _PlaylistSearchPageState();
}

class _PlaylistSearchPageState extends ConsumerState<PlaylistSearchPage> {
  final _searchController = TextEditingController();
  final _searchFocusNode = FocusNode();

  /// 已送出線上歌詞搜尋的關鍵字;與目前輸入相同時顯示線上結果,
  /// 使用者改了關鍵字就回到本機搜尋。
  String? _onlineKeyword;

  /// 目前的關鍵字在本機是否找不到歌曲與播放清單(每次 build 更新),
  /// 用來決定按搜尋鍵時要不要到線上找歌詞。
  var _noLocalResults = false;

  /// 搜尋分頁用來偵測「切回這個分頁」的路由監聽(只有分頁根頁會掛)。
  GoRouterDelegate? _routerDelegate;
  var _wasOnSearchTab = true;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!widget.isTabRoot || _routerDelegate != null) return;
    _routerDelegate = GoRouter.of(context).routerDelegate
      ..addListener(_onRouteChanged);
  }

  /// 從其他分頁切回搜尋分頁時重新聚焦搜尋欄;第一次進來由 autofocus 處理。
  void _onRouteChanged() {
    final onSearchTab =
        _routerDelegate?.currentConfiguration.uri.path ==
        PlaylistSearchPage.searchTabPath;
    final entered = onSearchTab && !_wasOnSearchTab;
    _wasOnSearchTab = onSearchTab;
    if (!entered) return;
    // 等分頁切換完成、搜尋欄回到畫面上再聚焦。
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _searchFocusNode.requestFocus();
    });
  }

  PlaylistSearchScope get _scope =>
      (playlistId: widget.playlistId, folderPath: widget.folderPath);

  @override
  void dispose() {
    // 從媒體庫進來且有輸入過才記(不送搜尋字),避免每次輸入都記一筆。
    if (widget.playlistId == null && _searchController.text.trim().isNotEmpty) {
      logAnalyticsAction(LibraryAction.search);
    }
    _routerDelegate?.removeListener(_onRouteChanged);
    _searchFocusNode.dispose();
    _searchController.dispose();
    super.dispose();
  }

  /// 把目前的關鍵字記進搜尋紀錄(只有搜尋分頁有紀錄):按下鍵盤的搜尋鍵,
  /// 或點了搜尋結果時才記,避免每打一個字就記一筆。
  void _rememberQuery() {
    if (!widget.isTabRoot) return;
    ref.read(searchHistoryProvider.notifier).add(_searchController.text);
  }

  /// 點搜尋紀錄:把關鍵字填回搜尋欄並重新搜尋。
  void _applyKeyword(String keyword) {
    _searchController.value = TextEditingValue(
      text: keyword,
      selection: TextSelection.collapsed(offset: keyword.length),
    );
    ref.read(playlistSearchQueryProvider(_scope).notifier).state = keyword;
    _rememberQuery();
  }

  /// 拿目前的關鍵字到線上找歌詞(搜尋分頁輸入關鍵字後最上面那一列)。
  void _searchLyricsOnline() {
    final keyword = _searchController.text.trim();
    if (keyword.isEmpty) return;
    // 只記有送出查詢,不送關鍵字(隱私)。
    logAnalyticsAction(LyricsAction.onlineSearchQuery);
    _rememberQuery();
    // 收起鍵盤,讓搜尋狀態 / 結果列表有完整空間可看。
    _searchFocusNode.unfocus();
    setState(() => _onlineKeyword = keyword);
  }

  /// 按下鍵盤的搜尋鍵:記進搜尋紀錄;本機沒有結果時直接到線上找歌詞。
  void _onSubmitted() {
    _rememberQuery();
    if (widget.isTabRoot && _noLocalResults) _searchLyricsOnline();
  }

  /// 搜尋範圍是某個播放清單 / 資料夾時,記下「剛從它播放了曲目」
  /// (列表的「最近播放」排序用)。
  void _markScopePlayed() {
    if (widget.playlistId case final id?) {
      ref.read(playlistRepositoryProvider).markPlayed(id);
    } else if (widget.folderPath case final path?) {
      ref.read(folderLastPlayedProvider.notifier).markPlayed(path);
    }
  }

  Future<void> _play(Track track) async {
    _rememberQuery();
    _markScopePlayed();
    await ref.read(playbackControllerProvider).playTrack(track);
  }

  /// 依序播放全部搜尋到的曲目。
  Future<void> _playAll(List<Track> tracks) async {
    _rememberQuery();
    _markScopePlayed();
    await ref.read(playbackControllerProvider).playTracksAt(tracks, 0);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        // 搜尋欄緊鄰返回鍵:返回鍵縮到最小點擊尺寸 48(預設 56 會在
        // 箭頭右側多出空白),並取消標題間距。
        // 分頁根頁沒有返回鍵,搜尋欄左側改留與右側相同的 16。
        automaticallyImplyLeading: !widget.isTabRoot,
        leadingWidth: widget.isTabRoot ? null : 48,
        titleSpacing: widget.isTabRoot ? 16 : 0,
        title: TrackSearchField(
          controller: _searchController,
          focusNode: _searchFocusNode,
          // 搜尋分頁的提示講清楚能搜什麼;清單 / 資料夾內搜尋用通用的「搜尋」。
          hintText: widget.isTabRoot ? l10n.search_tab_field_hint : null,
          onSubmitted: (_) => _onSubmitted(),
          onChanged: (value) =>
              ref.read(playlistSearchQueryProvider(_scope).notifier).state =
                  value,
        ),
        // 搜尋欄右側留白,不貼齊螢幕邊緣。
        actions: const [SizedBox(width: 16)],
      ),
      body: _buildBody(l10n),
    );
  }

  /// 整個媒體庫的搜尋(非單一清單 / 資料夾)才列出播放清單。
  bool get _searchesPlaylists =>
      widget.playlistId == null && widget.folderPath == null;

  /// 名稱符合 [query] 的播放清單(只比對名稱,不比對清單內的曲目);
  /// 使用者清單在前、系統清單在後(與播放清單頁一致)。
  List<_PlaylistMatch> _matchPlaylists(AppLocalizations l10n, String query) {
    final all = ref.watch(playlistsProvider).valueOrNull ?? const [];
    final ordered = [
      ...all.where((p) => !p.isSystem),
      ...all.where((p) => p.isSystem),
    ];
    final result = <_PlaylistMatch>[];
    for (final playlist in ordered) {
      final name = playlistDisplayName(playlist, l10n);
      if (!name.toLowerCase().contains(query)) continue;
      // 項目數與播放清單頁相同的來源:最近播放、書籤各有自己的紀錄。
      final count = playlist.isRecentlyPlayed
          ? ref.watch(recentlyPlayedProvider).length
          : playlist.isBookmarks
          ? ref.watch(outputBookmarkItemsProvider).length
          : ref.watch(playlistTracksProvider(playlist.id)).length;
      result.add((playlist: playlist, name: name, count: count));
    }
    return result;
  }

  Widget _buildBody(AppLocalizations l10n) {
    final query = ref.watch(playlistSearchQueryProvider(_scope)).trim();
    final results = ref.watch(playlistSearchResultsProvider(_scope));

    if (query.isEmpty) {
      if (!widget.isTabRoot) {
        return PlaylistSearchHint(message: l10n.playlist_search_hint);
      }
      // 搜尋分頁尚未輸入時只列搜尋紀錄(沒有紀錄就留白);中央的提示面板先不顯示。
      final history = ref.watch(searchHistoryProvider);
      if (history.isEmpty) return const SizedBox.shrink();
      // 用 ListView 讓鍵盤開著、紀錄又多時仍可捲動。
      return ListView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        children: [
          SearchHistorySection(
            keywords: history,
            onSelected: _applyKeyword,
            onClear: ref.read(searchHistoryProvider.notifier).clear,
          ),
        ],
      );
    }
    final playlistMatches = _searchesPlaylists
        ? _matchPlaylists(l10n, query.toLowerCase())
        : const <_PlaylistMatch>[];
    _noLocalResults = results.isEmpty && playlistMatches.isEmpty;
    // 搜尋分頁:已用這個關鍵字送出線上歌詞搜尋時顯示線上結果
    // (不論本機有沒有符合的歌曲)。
    if (widget.isTabRoot && _onlineKeyword == query) {
      return SearchLyricsOnlineResults(keyword: query);
    }
    if (_noLocalResults) {
      final noResult = PlaylistSearchHint(
        message: l10n.playlist_search_no_result,
      );
      if (!widget.isTabRoot) return noResult;
      return ListView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        children: [
          const SizedBox(height: 6),
          SearchLyricsOnlineCard(keyword: query, onTap: _searchLyricsOnline),
          noResult,
        ],
      );
    }

    // 「最近播放」「有歌詞」「本地音樂」是唯讀系統清單,動作選單不提供「從清單移除」。
    final playlists = ref.watch(playlistsProvider).valueOrNull ?? const [];
    final playlist = playlists
        .where((p) => p.id == widget.playlistId)
        .firstOrNull;
    final readOnly =
        playlist != null &&
        (playlist.isRecentlyPlayed || playlist.isWithLyrics);
    final removablePlaylistId = readOnly ? null : widget.playlistId;

    final scheme = Theme.of(context).colorScheme;
    final audio = ref.watch(audioPlayerServiceProvider);
    return StreamBuilder<SequenceState?>(
      stream: audio.player.sequenceStateStream,
      builder: (context, snapshot) {
        final tag = snapshot.data?.currentSource?.tag;
        final currentId = tag is MediaItem ? tag.id : null;
        return CustomScrollView(
          // 捲動結果時收起鍵盤,讓出畫面。
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          slivers: [
            // 搜尋分頁:打字階段還不確定要找本機歌曲還是線上歌詞,
            // 最上面固定提供「搜尋『關鍵字』的歌詞」。
            if (widget.isTabRoot)
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: SearchLyricsOnlineCard(
                    keyword: query,
                    onTap: _searchLyricsOnline,
                  ),
                ),
              ),
            // 歌曲在前、播放清單在後。
            if (results.isNotEmpty) ...[
              SliverToBoxAdapter(
                child: PlaylistSearchSectionHeader(
                  title: l10n.library_songs,
                  playAllLabel: l10n.playlist_play_all,
                  onPlayAll: () => _playAll(results),
                ),
              ),
              SliverList.builder(
                itemCount: results.length,
                itemBuilder: (context, index) {
                  final track = results[index];
                  void showActions() => showPlaylistTrackActionsSheet(
                    context,
                    ref,
                    track,
                    playlistId: removablePlaylistId,
                  );
                  return TrackListTile(
                    key: ValueKey(track.trackId),
                    track: track,
                    audio: audio,
                    isCurrent: track.trackId == currentId,
                    highlight: query,
                    // 右側只留 4:更多鍵本身已有留白。
                    contentPadding: const EdgeInsetsDirectional.only(
                      start: 16,
                      end: 4,
                    ),
                    trailing: IconButton(
                      icon: Icon(
                        Icons.more_vert_rounded,
                        color: scheme.outline,
                      ),
                      onPressed: showActions,
                    ),
                    onTap: () => _play(track),
                    onLongPress: showActions,
                  );
                },
              ),
            ],
            if (playlistMatches.isNotEmpty) ...[
              SliverToBoxAdapter(
                child: PlaylistSearchSectionHeader(title: l10n.tab_playlists),
              ),
              SliverList.builder(
                itemCount: playlistMatches.length,
                itemBuilder: (context, index) {
                  final match = playlistMatches[index];
                  return PlaylistSearchResultCard(
                    key: ValueKey(match.playlist.id),
                    name: match.name,
                    count: match.count,
                    query: query,
                    icon: playlistTypeIcon(match.playlist, scheme),
                    // 清單內頁屬於「音訊」分頁:從搜尋分頁點進去時切到該分頁
                    // 開啟(搜尋分頁的關鍵字與結果會留著);
                    // 已在音訊分頁內的搜尋頁則直接疊上去。
                    onTap: () {
                      _rememberQuery();
                      final location =
                          '/library/playlists/${match.playlist.id}';
                      if (widget.isTabRoot) {
                        context.go(location);
                      } else {
                        context.push(location);
                      }
                    },
                  );
                },
              ),
            ],
            // 內容會延伸到半透明的底部導覽列後方,底部補上其高度,最後一列才不會被蓋住。
            SliverPadding(
              padding: EdgeInsets.only(
                bottom: 16 + MediaQuery.paddingOf(context).bottom,
              ),
            ),
          ],
        );
      },
    );
  }
}

/// 名稱符合關鍵字的播放清單:顯示名稱與項目數。
typedef _PlaylistMatch = ({PlaylistEntity playlist, String name, int count});
