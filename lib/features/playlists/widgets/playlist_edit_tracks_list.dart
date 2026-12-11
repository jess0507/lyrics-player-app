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
        const handle = Padding(
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: Icon(Icons.drag_handle),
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
                : IconTheme.merge(
                    data: IconThemeData(
                      color: scheme.onSurface.withValues(alpha: 0.38),
                    ),
                    child: handle,
                  ),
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
