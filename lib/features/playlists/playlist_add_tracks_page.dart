import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:seek_player/core/analytics/analytics_events.dart';
import 'package:seek_player/core/analytics/analytics_reporter.dart';
import 'package:seek_player/core/audio/audio_player_service.dart';
import 'package:seek_player/features/music_list/providers/music_library.dart';
import 'package:seek_player/features/playlists/providers/playlist_track_id_set_provider.dart';
import 'package:seek_player/features/playlists/services/playlist_repository.dart';
import 'package:seek_player/features/playlists/widgets/playlist_add_tracks_list.dart';
import 'package:seek_player/features/playlists/widgets/playlist_edit_tracks_list.dart';
import 'package:seek_player/features/playlists/widgets/playlist_remove_all_button.dart';
import 'package:seek_player/features/playlists/widgets/playlist_select_all_tile.dart';
import 'package:seek_player/features/tools/models/track_picker_source.dart';
import 'package:seek_player/features/tools/models/track_picker_state.dart';
import 'package:seek_player/features/tools/models/track_sort.dart';
import 'package:seek_player/features/tools/providers/track_picker_controller.dart';
import 'package:seek_player/features/tools/widgets/folder_menu_button.dart';
import 'package:seek_player/features/tools/widgets/track_picker_toolbar.dart';
import 'package:seek_player/features/tools/widgets/track_search_field.dart';
import 'package:seek_player/features/tools/widgets/track_sort_sheet.dart';
import 'package:seek_player/l10n/app_localizations.dart';
import 'package:seek_player/shared/widgets/keyboard_overlay_scope.dart';

/// 由右至左滑入全螢幕「新增至這個播放清單」頁(page route,開法比照
/// 全螢幕播放頁的 `PlayerPageController.open`,僅滑入方向不同)。
///
/// [reorderable] 為 true 時顯示可拖曳排序的「編輯播放清單」版面
/// ([PlaylistEditTracksList]),只列出已加入的曲目；
/// 否則為單純新增/移除曲目的「增加項目」版面([PlaylistAddTracksList]),
/// 只列出進入本頁「當下」尚未加入的曲目
/// （進頁後的快照,頁面內加入/移除都不會讓項目消失或重新出現）。
/// 兩種版面上方都有資料夾 / 搜尋 / 排序工具列。
Future<void> showPlaylistAddTracksPage(
  BuildContext context,
  int playlistId, {
  bool reorderable = false,
}) {
  return Navigator.of(context, rootNavigator: true).push(
    PageRouteBuilder<void>(
      transitionDuration: const Duration(milliseconds: 300),
      reverseTransitionDuration: const Duration(milliseconds: 250),
      pageBuilder: (context, animation, secondaryAnimation) =>
          PlaylistAddTracksPage(
            playlistId: playlistId,
            reorderable: reorderable,
          ),
      transitionsBuilder: (context, animation, secondaryAnimation, child) =>
          SlideTransition(
            position: animation.drive(
              Tween(
                begin: const Offset(1, 0),
                end: Offset.zero,
              ).chain(CurveTween(curve: Curves.easeOutCubic)),
            ),
            child: child,
          ),
    ),
  );
}

/// 列出整個音樂庫供挑選加入 [playlistId]。
class PlaylistAddTracksPage extends ConsumerStatefulWidget {
  const PlaylistAddTracksPage({
    super.key,
    required this.playlistId,
    this.reorderable = false,
  });

  final int playlistId;
  final bool reorderable;

  @override
  ConsumerState<PlaylistAddTracksPage> createState() =>
      _PlaylistAddTracksPageState();
}

class _PlaylistAddTracksPageState extends ConsumerState<PlaylistAddTracksPage> {
  /// 曲目來源:「編輯播放清單」為已加入的曲目(依清單順序),「增加項目」為
  /// 進頁當下尚未加入的曲目快照(見 playlistAddCandidatesProvider)。
  /// 資料夾 / 搜尋 / 排序條件與篩選排序後的清單都在 controller。
  late final TrackPickerSource _source = (
    kind: widget.reorderable
        ? TrackPickerSourceKind.playlistTracks
        : TrackPickerSourceKind.playlistCandidates,
    playlistId: widget.playlistId,
  );

  TrackPickerController get _picker =>
      ref.read(trackPickerControllerProvider(_source).notifier);

  var _searching = false;
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _editSort() async {
    final sort = await showTrackSortSheet(
      context,
      current: ref.read(trackPickerControllerProvider(_source)).sort,
      // 「編輯播放清單」多提供清單順序(唯一可拖曳排序的排序方式)。
      fields: widget.reorderable ? TrackSortField.forPlaylist : null,
    );
    if (sort == null) return;
    logAnalyticsAction(
      PlaylistAction.changeSort,
      source: _analyticsSource,
      option: sort.field,
    );
    if (mounted) _picker.setSort(sort);
  }

  /// 事件來源:「編輯播放清單」或「增加項目」版面。
  AnalyticsSource get _analyticsSource => widget.reorderable
      ? AnalyticsSource.editTracks
      : AnalyticsSource.addTracks;

  void _toggleSearch() => setState(() {
    _searching = !_searching;
    if (!_searching) {
      // 離開搜尋時才記(不送搜尋字)。
      if (_searchController.text.trim().isNotEmpty) {
        logAnalyticsAction(PlaylistAction.search, source: _analyticsSource);
      }
      _searchController.clear();
      _picker.setQuery('');
    }
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final libraryEmpty = ref.watch(
      musicLibraryProvider.select((l) => l.valueOrNull?.isEmpty ?? true),
    );
    // 只在這個清單的曲目變動時更新(其他清單的變動不重建本頁)。
    final addedIds = ref.watch(playlistTrackIdSetProvider(widget.playlistId));
    final audio = ref.watch(audioPlayerServiceProvider);
    // 資料夾分組、篩選、排序都在 controller 算好,這裡只負責畫。
    final picker = ref.watch(trackPickerControllerProvider(_source));

    void toggle(String trackId, bool added) {
      final repo = ref.read(playlistRepositoryProvider);
      logAnalyticsAction(
        added ? PlaylistAction.removeTrack : PlaylistAction.addTrack,
        source: _analyticsSource,
      );
      if (added) {
        repo.removeTrack(widget.playlistId, trackId);
      } else {
        repo.addTrack(widget.playlistId, trackId);
      }
    }

    final searching = _searching;

    return KeyboardOverlayScope(
      child: PopScope(
        // 搜尋中按返回只關閉搜尋、回到原本的頂欄,不離開本頁。
        canPop: !searching,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) _toggleSearch();
        },
        child: Scaffold(
          appBar: AppBar(
            // 由右至左滑入的頁面,以標準返回鍵收回本頁;搜尋中只關閉搜尋。
            leading: searching
                ? BackButton(onPressed: _toggleSearch)
                : const BackButton(),
            // 搜尋欄緊鄰返回鍵:返回鍵縮到最小點擊尺寸 48,並取消標題間距。
            leadingWidth: searching ? 48 : null,
            titleSpacing: searching ? 0 : null,
            title: searching
                ? TrackSearchField(
                    controller: _searchController,
                    onChanged: _picker.setQuery,
                  )
                : Text(
                    widget.reorderable
                        ? l10n.playlist_edit_tracks
                        : l10n.playlist_add_tracks,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
            // 搜尋欄右側留白,不貼齊螢幕邊緣。
            actions: [if (searching) const SizedBox(width: 16)],
          ),
          body: libraryEmpty
              ? _EmptyMessage(text: l10n.music_empty)
              : SafeArea(
                  top: false,
                  child: picker.sourceCount == 0
                      ? _EmptyMessage(
                          text: widget.reorderable
                              ? l10n.playlist_empty
                              : l10n.playlist_all_added,
                        )
                      : _buildFilteredList(
                          l10n,
                          picker,
                          addedIds,
                          audio,
                          toggle,
                        ),
                ),
        ),
      ),
    );
  }

  /// 工具列(資料夾 / 搜尋 / 排序)+ [picker] 篩選、排序後的清單。
  Widget _buildFilteredList(
    AppLocalizations l10n,
    TrackPickerState picker,
    Set<String> addedIds,
    AudioPlayerService audio,
    void Function(String trackId, bool added) toggle,
  ) {
    final visibleTracks = picker.visibleTracks;
    return Column(
      children: [
        TrackPickerToolbar(
          folderButton: FolderMenuButton(
            folders: picker.folders,
            totalCount: picker.sourceCount,
            selected: picker.folder,
            onSelected: (path) {
              // option = 是否選「全部」;不送資料夾路徑。
              logAnalyticsAction(
                PlaylistAction.filterFolder,
                source: _analyticsSource,
                option: path == null,
              );
              _picker.setFolder(path);
            },
          ),
          onSearch: _toggleSearch,
          onSort: _editSort,
          actions: [
            if (widget.reorderable)
              PlaylistRemoveAllButton(
                playlistId: widget.playlistId,
                tracks: visibleTracks,
                analyticsSource: _analyticsSource,
              ),
          ],
        ),
        // 「新增歌曲」版面:清單上方固定一列「全選」。
        if (!widget.reorderable && visibleTracks.isNotEmpty)
          PlaylistSelectAllTile(
            playlistId: widget.playlistId,
            tracks: visibleTracks,
            addedIds: addedIds,
            analyticsSource: _analyticsSource,
          ),
        Expanded(
          child: visibleTracks.isEmpty
              ? Center(child: Text(l10n.playlist_search_no_result))
              : widget.reorderable
              ? PlaylistEditTracksList(
                  playlistId: widget.playlistId,
                  addedTracks: visibleTracks,
                  audio: audio,
                  // 顯示內容等於完整清單順序時才能拖曳排序。
                  reorderable: picker.isFullOrder,
                  onRemove: (trackId) => toggle(trackId, true),
                )
              : PlaylistAddTracksList(
                  tracks: visibleTracks,
                  addedIds: addedIds,
                  audio: audio,
                  onToggle: toggle,
                ),
        ),
      ],
    );
  }
}

class _EmptyMessage extends StatelessWidget {
  const _EmptyMessage({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Text(text, textAlign: TextAlign.center),
      ),
    );
  }
}
