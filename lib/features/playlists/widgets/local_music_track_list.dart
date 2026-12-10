import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:just_audio/just_audio.dart';
import 'package:just_audio_background/just_audio_background.dart';
import 'package:seek_player/core/analytics/analytics_events.dart';
import 'package:seek_player/core/analytics/analytics_reporter.dart';
import 'package:seek_player/core/audio/audio_player_service.dart';
import 'package:seek_player/core/permissions/permission_service.dart';
import 'package:seek_player/features/library/providers/folder_last_played_controller.dart';
import 'package:seek_player/features/library/providers/local_music_sort_controller.dart';
import 'package:seek_player/features/music_list/models/track.dart';
import 'package:seek_player/features/music_list/providers/music_library.dart';
import 'package:seek_player/features/music_list/widgets/track_actions_sheet.dart';
import 'package:seek_player/features/player/providers/playback_controller.dart';
import 'package:seek_player/features/playlists/models/track_folder.dart';
import 'package:seek_player/features/tools/providers/track_file_stats_provider.dart';
import 'package:seek_player/features/tools/providers/track_play_stats_provider.dart';
import 'package:seek_player/l10n/app_localizations.dart';
import 'package:seek_player/shared/widgets/empty_state_view.dart';
import 'package:seek_player/shared/widgets/rescan_button.dart';
import 'package:seek_player/shared/widgets/track_list_tile.dart';

/// 本地音樂的曲目清單(不含頂欄):內容即裝置音樂庫的曲目,不落地 Isar、不參與
/// 同步,直接由 music library 衍生。唯讀 — 不可新增 / 移除 / 手動調整順序,
/// 僅能下拉重新掃描、逐首播放與開啟曲目操作選單(加入清單、檢視資訊)。
/// 依 localMusicSortProvider 記下的排序顯示,全部曲目與每個資料夾各記各的。
///
/// [folderPath] 為 null 時列全部曲目,是「媒體庫」分頁的本地音樂區塊
/// (見 LibraryPage);帶值時只列該目錄的曲目(見 LocalMusicPlaylistPage)。
class LocalMusicTrackList extends ConsumerStatefulWidget {
  const LocalMusicTrackList({super.key, this.folderPath});

  /// 只顯示此目錄下的曲目;null 為全部曲目。
  final String? folderPath;

  @override
  ConsumerState<LocalMusicTrackList> createState() =>
      _LocalMusicTrackListState();
}

class _LocalMusicTrackListState extends ConsumerState<LocalMusicTrackList> {
  bool _scanning = false;

  @override
  void initState() {
    super.initState();
    // 資料夾頁由資料夾列表進入,音樂庫已掃描過,不需自動重掃。
    if (widget.folderPath != null) return;
    WidgetsBinding.instance.addPostFrameCallback((_) => _autoRescanIfEmpty());
  }

  /// 首次顯示時,若載入後音樂庫為空(多半是尚未授權,build 不主動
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
    if (tracks.isEmpty) {
      // 掃描中(首次載入、匯入後或手動重新掃描)且清單為空時,中央改顯示
      // loading,不顯示空狀態與重新掃描按鈕。
      if (_scanning || library.isLoading) {
        return const Center(child: CircularProgressIndicator());
      }
      return EmptyStateView(
        message: l10n.music_empty,
        action: RescanButton(onPressed: _onRescanPressed),
      );
    }
    final stats = ref.watch(trackFileStatsProvider).valueOrNull ?? const {};
    final plays = ref.watch(trackPlayStatsProvider);
    final sort = ref.watch(localMusicSortProvider(folderPath));
    return _buildTrackList(sort.apply(tracks, stats, plays));
  }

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
