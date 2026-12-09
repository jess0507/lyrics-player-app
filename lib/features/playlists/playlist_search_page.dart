import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:just_audio/just_audio.dart';
import 'package:just_audio_background/just_audio_background.dart';
import 'package:seek_player/core/analytics/analytics_events.dart';
import 'package:seek_player/core/analytics/analytics_reporter.dart';
import 'package:seek_player/core/audio/audio_player_service.dart';
import 'package:seek_player/features/bookmarks/providers/output_bookmark_items_provider.dart';
import 'package:seek_player/features/music_list/models/track.dart';
import 'package:seek_player/features/player/providers/playback_controller.dart';
import 'package:seek_player/features/playlists/models/playlist_display_name.dart';
import 'package:seek_player/features/playlists/models/playlist_entity.dart';
import 'package:seek_player/features/playlists/models/track_folder.dart';
import 'package:seek_player/features/playlists/providers/playlist_search_query_provider.dart';
import 'package:seek_player/features/playlists/providers/playlist_search_results_provider.dart';
import 'package:seek_player/features/playlists/providers/playlist_tracks_provider.dart';
import 'package:seek_player/features/playlists/providers/playlists_provider.dart';
import 'package:seek_player/features/playlists/providers/recently_played_provider.dart';
import 'package:seek_player/features/playlists/widgets/playlist_search_hint.dart';
import 'package:seek_player/features/playlists/widgets/playlist_search_result_card.dart';
import 'package:seek_player/features/playlists/widgets/playlist_search_section_header.dart';
import 'package:seek_player/features/playlists/widgets/playlist_type_icon.dart';
import 'package:seek_player/features/playlists/widgets/playlist_track_actions_sheet.dart';
import 'package:seek_player/features/tools/widgets/track_search_field.dart';
import 'package:seek_player/l10n/app_localizations.dart';
import 'package:seek_player/shared/widgets/track_list_tile.dart';

/// 曲目搜尋頁:輸入關鍵字後列出符合的曲目(標題或歌手),命中的片段標成主題色。
/// 從媒體庫進入、搜尋整個音樂庫時,另外列出名稱符合或含有符合曲目的播放清單。
/// [playlistId] 為 null 代表「本地音樂」虛擬清單,搜尋範圍是整個音樂庫;
/// 再帶 [folderPath] 時只搜尋該資料夾(由媒體庫的資料夾頁進入)。
class PlaylistSearchPage extends ConsumerStatefulWidget {
  const PlaylistSearchPage({
    super.key,
    required this.playlistId,
    this.folderPath,
  });

  final int? playlistId;

  /// 只搜尋此目錄下的曲目;null 不限資料夾。
  final String? folderPath;

  /// 路由上帶資料夾路徑的 query 參數名(`/library/search?folder=...`)。
  static const folderQuery = 'folder';

  @override
  ConsumerState<PlaylistSearchPage> createState() => _PlaylistSearchPageState();
}

class _PlaylistSearchPageState extends ConsumerState<PlaylistSearchPage> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    // 從媒體庫進來且有輸入過才記(不送搜尋字),避免每次輸入都記一筆。
    if (widget.playlistId == null && _searchController.text.trim().isNotEmpty) {
      logAnalyticsAction(LibraryAction.search);
    }
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _play(Track track) async {
    await ref.read(playbackControllerProvider).playTrack(track);
  }

  /// 依序播放全部搜尋到的曲目。
  Future<void> _playAll(List<Track> tracks) async {
    await ref.read(playbackControllerProvider).playTracksAt(tracks, 0);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        // 搜尋欄緊鄰返回鍵:返回鍵縮到最小點擊尺寸 48(預設 56 會在
        // 箭頭右側多出空白),並取消標題間距。
        leadingWidth: 48,
        titleSpacing: 0,
        title: TrackSearchField(
          controller: _searchController,
          onChanged: (value) =>
              ref.read(playlistSearchQueryProvider.notifier).state = value,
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

  /// 名稱符合 [query],或裡面有曲目符合的播放清單;使用者清單在前、
  /// 系統清單在後(與播放清單頁一致)。
  List<_PlaylistMatch> _matchPlaylists(AppLocalizations l10n, String query) {
    bool matches(Track t) =>
        t.title.toLowerCase().contains(query) ||
        (t.artist?.toLowerCase().contains(query) ?? false);

    final all = ref.watch(playlistsProvider).valueOrNull ?? const [];
    final ordered = [
      ...all.where((p) => !p.isSystem),
      ...all.where((p) => p.isSystem),
    ];
    final result = <_PlaylistMatch>[];
    for (final playlist in ordered) {
      // 與播放清單頁相同的項目來源:最近播放、書籤各有自己的紀錄。
      final tracks = playlist.isRecentlyPlayed
          ? [for (final item in ref.watch(recentlyPlayedProvider)) item.track]
          : playlist.isBookmarks
          ? [
              for (final item in ref.watch(outputBookmarkItemsProvider))
                item.track,
            ]
          : ref.watch(playlistTracksProvider(playlist.id));
      final name = playlistDisplayName(playlist, l10n);
      final matchedTitle = tracks.where(matches).firstOrNull?.title;
      if (matchedTitle == null && !name.toLowerCase().contains(query)) {
        continue;
      }
      result.add((
        playlist: playlist,
        name: name,
        count: tracks.length,
        matchedTitle: matchedTitle,
      ));
    }
    return result;
  }

  Widget _buildBody(AppLocalizations l10n) {
    final query = ref.watch(playlistSearchQueryProvider).trim();
    final folderPath = widget.folderPath;
    final allResults = ref.watch(
      playlistSearchResultsProvider(widget.playlistId),
    );
    final results = folderPath == null
        ? allResults
        : [
            for (final t in allResults)
              if (TrackFolder.dirOf(t.filePath) == folderPath) t,
          ];

    if (query.isEmpty) {
      return PlaylistSearchHint(message: l10n.playlist_search_hint);
    }
    final playlistMatches = _searchesPlaylists
        ? _matchPlaylists(l10n, query.toLowerCase())
        : const <_PlaylistMatch>[];
    if (results.isEmpty && playlistMatches.isEmpty) {
      return PlaylistSearchHint(message: l10n.playlist_search_no_result);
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
                    matchedTitle: match.matchedTitle,
                    icon: playlistTypeIcon(match.playlist, scheme),
                    onTap: () =>
                        context.push('/library/playlists/${match.playlist.id}'),
                  );
                },
              ),
            ],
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

/// 搜尋命中的播放清單:顯示名稱、項目數,以及清單內第一首符合的曲名
/// (只有名稱符合時為 null)。
typedef _PlaylistMatch = ({
  PlaylistEntity playlist,
  String name,
  int count,
  String? matchedTitle,
});
