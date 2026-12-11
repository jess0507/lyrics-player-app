import 'package:flutter/material.dart';

import 'package:seek_player/core/audio/audio_player_service.dart';
import 'package:seek_player/shared/widgets/track_list_tile.dart';
import 'package:seek_player/features/music_list/models/track.dart';

/// 「編輯播放清單」清單:列出編輯中的曲目([addedTracks]),
/// 項目左側為刪除(移出清單)按鈕,右側為拖曳排序圖示。
/// 刪除與排序都只回報給呼叫端暫存,不直接寫入播放清單。
///
/// [reorderable] 為 false 時(清單經篩選 / 搜尋 / 非清單順序排序,
/// 顯示順序不等於清單順序)拖曳圖示變灰停用,只能刪除。
class PlaylistEditTracksList extends StatelessWidget {
  const PlaylistEditTracksList({
    super.key,
    required this.addedTracks,
    required this.audio,
    required this.onRemove,
    required this.onReorder,
    this.reorderable = true,
  });

  final List<Track> addedTracks;
  final AudioPlayerService audio;
  final void Function(String trackId) onRemove;

  /// 拖曳後 [addedTracks] 的新順序(trackId)。
  final void Function(List<String> trackIds) onReorder;

  /// 為 true 時 [addedTracks] 必須是完整且依清單順序的曲目。
  final bool reorderable;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return ReorderableListView.builder(
      buildDefaultDragHandles: false,
      itemCount: addedTracks.length,
      itemBuilder: (context, index) {
        final track = addedTracks[index];
        // 左右不留白、加寬,整塊都是可按住拖曳的範圍。
        // 透明底讓圖示以外的空白處也接得到觸控。
        final handle = ColoredBox(
          color: Colors.transparent,
          child: SizedBox(
            width: 56,
            height: 40,
            child: Icon(
              Icons.drag_handle_rounded,
              // 與播放頁「更多」等輔助按鈕同為偏淡的灰;不能拖曳時再調淡。
              color: reorderable
                  ? scheme.outline
                  : scheme.outline.withValues(alpha: 0.38),
            ),
          ),
        );
        return Row(
          key: ValueKey(track.trackId),
          children: [
            IconButton(
              icon: Icon(Icons.remove_circle_outline, color: scheme.error),
              onPressed: () => onRemove(track.trackId),
            ),
            Expanded(
              child: TrackListTile(
                track: track,
                audio: audio,
                contentPadding: EdgeInsets.zero,
              ),
            ),
            reorderable
                ? ReorderableDragStartListener(index: index, child: handle)
                : handle,
          ],
        );
      },
      onReorderItem: (oldIndex, newIndex) {
        final ids = addedTracks.map((t) => t.trackId).toList();
        final moved = ids.removeAt(oldIndex);
        ids.insert(newIndex, moved);
        onReorder(ids);
      },
    );
  }
}
