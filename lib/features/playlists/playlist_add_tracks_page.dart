import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:seek_player/core/analytics/analytics_events.dart';
import 'package:seek_player/core/analytics/analytics_reporter.dart';
import 'package:seek_player/core/audio/audio_player_service.dart';
import 'package:seek_player/features/music_list/providers/music_library.dart';
import 'package:seek_player/features/music_list/models/track.dart';
import 'package:seek_player/features/playlists/providers/playlist_track_ids_provider.dart';
import 'package:seek_player/features/playlists/services/playlist_repository.dart';
import 'package:seek_player/features/playlists/widgets/playlist_add_tracks_list.dart';
import 'package:seek_player/features/playlists/widgets/playlist_confirm_button.dart';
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
/// 否則為勾選曲目的「新增歌曲」版面([PlaylistAddTracksList]),
/// 只列出進入本頁「當下」尚未加入的曲目。
/// 兩種版面上方都有資料夾 / 搜尋 / 排序工具列。
///
/// 勾選、移除、拖曳排序都只是頁面內的暫存,按下底部的確認鈕才一次寫回
/// 播放清單;直接返回則放棄這次的變更。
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

  /// 「新增歌曲」:已勾選、尚未寫入的 trackId(依勾選順序)。
  final _selected = <String>{};

  /// 「編輯播放清單」:已標記移除、尚未寫入的 trackId。
  final _removed = <String>{};

  /// 「編輯播放清單」:拖曳後的清單順序;null 代表沒拖曳過(維持原順序)。
  List<String>? _draftOrder;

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

  void _toggleSelected(String trackId) {
    final selected = _selected.contains(trackId);
    logAnalyticsAction(
      selected ? PlaylistAction.removeTrack : PlaylistAction.addTrack,
      source: _analyticsSource,
    );
    setState(() {
      if (!_selected.remove(trackId)) _selected.add(trackId);
    });
  }

  /// 全選 / 取消全選目前列出的 [tracks](其他篩選條件下勾選的不受影響)。
  void _toggleSelectAll(List<Track> tracks, bool allSelected) {
    logAnalyticsAction(
      allSelected
          ? PlaylistAction.deselectAllTracks
          : PlaylistAction.selectAllTracks,
      source: _analyticsSource,
    );
    setState(() {
      final ids = tracks.map((t) => t.trackId);
      if (allSelected) {
        _selected.removeAll(ids);
      } else {
        _selected.addAll(ids);
      }
    });
  }

  /// 把勾選的曲目一次加入播放清單後離開本頁。
  Future<void> _applySelected() async {
    final navigator = Navigator.of(context);
    await ref
        .read(playlistRepositoryProvider)
        .addTracks(widget.playlistId, _selected.toList());
    navigator.pop();
  }

  void _removeDraft(String trackId) {
    logAnalyticsAction(PlaylistAction.removeTrack, source: _analyticsSource);
    setState(() => _removed.add(trackId));
  }

  void _removeAllDraft(List<Track> tracks) {
    logAnalyticsAction(
      PlaylistAction.removeAllTracks,
      source: _analyticsSource,
    );
    setState(() => _removed.addAll(tracks.map((t) => t.trackId)));
  }

  void _reorderDraft(List<String> trackIds) {
    logAnalyticsAction(PlaylistAction.reorderTracks);
    setState(() => _draftOrder = trackIds);
  }

  /// 「編輯播放清單」要顯示的曲目:[picker] 篩選排序後的結果扣掉已標記移除者;
  /// 依清單順序排序時套用拖曳後的順序。
  List<Track> _draftTracks(TrackPickerState picker) {
    var tracks = picker.visibleTracks;
    if (_removed.isNotEmpty) {
      tracks = [
        for (final t in tracks)
          if (!_removed.contains(t.trackId)) t,
      ];
    }
    final order = _draftOrder;
    if (order == null || picker.sort.field != TrackSortField.custom) {
      return tracks;
    }
    final position = {for (var i = 0; i < order.length; i++) order[i]: i};
    final indexed = [
      for (var i = 0; i < tracks.length; i++)
        (
          // 拖曳後才出現的曲目(別處加入)排在最後,彼此維持原順序。
          position[tracks[i].trackId] ?? order.length + i,
          tracks[i],
        ),
    ]..sort((a, b) => a.$1.compareTo(b.$1));
    return [for (final e in indexed) e.$2];
  }

  bool get _editDirty => _removed.isNotEmpty || _draftOrder != null;

  /// 把移除與排序的結果一次寫回播放清單後離開本頁。
  Future<void> _applyEdits() async {
    final navigator = Navigator.of(context);
    final current = ref.read(playlistTrackIdsProvider(widget.playlistId));
    var ids = current;
    final order = _draftOrder;
    if (order != null) {
      final currentSet = current.toSet();
      final orderSet = order.toSet();
      ids = [
        for (final id in order)
          if (currentSet.contains(id)) id,
        // 不在拖曳清單裡的(檔案已不在音樂庫、或編輯期間別處加入)保留在最後。
        for (final id in current)
          if (!orderSet.contains(id)) id,
      ];
    }
    ids = [
      for (final id in ids)
        if (!_removed.contains(id)) id,
    ];
    await ref
        .read(playlistRepositoryProvider)
        .setTrackIds(widget.playlistId, ids);
    navigator.pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final libraryEmpty = ref.watch(
      musicLibraryProvider.select((l) => l.valueOrNull?.isEmpty ?? true),
    );
    final audio = ref.watch(audioPlayerServiceProvider);
    // 資料夾分組、篩選、排序都在 controller 算好,這裡只負責畫。
    final picker = ref.watch(trackPickerControllerProvider(_source));

    final searching = _searching;

    return KeyboardOverlayScope(
      child: PopScope(
        // 搜尋中按返回只關閉搜尋、回到原本的頂欄,不離開本頁,
        // 已勾選 / 編輯的內容也不受影響。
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
                      : _buildFilteredList(l10n, picker, audio),
                ),
        ),
      ),
    );
  }

  /// 工具列(資料夾 / 搜尋 / 排序)+ [picker] 篩選、排序後的清單 + 底部確認鈕。
  Widget _buildFilteredList(
    AppLocalizations l10n,
    TrackPickerState picker,
    AudioPlayerService audio,
  ) {
    final reorderable = widget.reorderable;
    final visibleTracks = reorderable
        ? _draftTracks(picker)
        : picker.visibleTracks;
    final allSelected =
        !reorderable &&
        visibleTracks.isNotEmpty &&
        visibleTracks.every((t) => _selected.contains(t.trackId));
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
            if (reorderable)
              PlaylistRemoveAllButton(
                onRemoveAll: visibleTracks.isEmpty
                    ? null
                    : () => _removeAllDraft(visibleTracks),
              ),
          ],
        ),
        // 「新增歌曲」版面:清單上方固定一列「全選」。
        if (!reorderable && visibleTracks.isNotEmpty)
          PlaylistSelectAllTile(
            allSelected: allSelected,
            onTap: () => _toggleSelectAll(visibleTracks, allSelected),
          ),
        Expanded(
          child: visibleTracks.isEmpty
              ? Center(
                  child: Text(
                    // 編輯中把曲目全移除(未搜尋 / 篩選)時顯示空清單訊息。
                    reorderable && picker.query.isEmpty && picker.folder == null
                        ? l10n.playlist_empty
                        : l10n.playlist_search_no_result,
                  ),
                )
              : reorderable
              ? PlaylistEditTracksList(
                  addedTracks: visibleTracks,
                  audio: audio,
                  // 顯示內容等於完整清單順序時才能拖曳排序。
                  reorderable: picker.isFullOrder,
                  onRemove: _removeDraft,
                  onReorder: _reorderDraft,
                )
              : PlaylistAddTracksList(
                  tracks: visibleTracks,
                  selectedIds: _selected,
                  audio: audio,
                  onToggle: _toggleSelected,
                ),
        ),
        // 按下才一次寫回播放清單;沒有勾選 / 沒有變更時停用。
        reorderable
            ? PlaylistConfirmButton(
                label: l10n.common_save,
                onPressed: _editDirty ? _applyEdits : null,
              )
            : PlaylistConfirmButton(
                label: _selected.isEmpty
                    ? l10n.playlist_add_tracks
                    : l10n.playlist_add_tracks_count(_selected.length),
                onPressed: _selected.isEmpty ? null : _applySelected,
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
