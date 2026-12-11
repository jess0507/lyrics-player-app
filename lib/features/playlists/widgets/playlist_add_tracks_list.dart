import 'package:flutter/material.dart';
import 'package:seek_player/core/audio/audio_player_service.dart';
import 'package:seek_player/features/music_list/models/track.dart';
import 'package:seek_player/shared/widgets/track_list_tile.dart';

/// 「新增歌曲」清單:每列左側為圓形勾選鈕,點整列切換是否選取;
/// 清單內容由呼叫端決定(進頁快照再經篩選 / 搜尋 / 排序)。
/// 選取只是頁面內的暫存([selectedIds]),按下底部按鈕才寫入播放清單。
class PlaylistAddTracksList extends StatelessWidget {
  const PlaylistAddTracksList({
    super.key,
    required this.tracks,
    required this.selectedIds,
    required this.audio,
    required this.onToggle,
  });

  final List<Track> tracks;
  final Set<String> selectedIds;
  final AudioPlayerService audio;

  final void Function(String trackId) onToggle;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return ListView.builder(
      itemCount: tracks.length,
      itemBuilder: (context, index) {
        final track = tracks[index];
        final selected = selectedIds.contains(track.trackId);
        return Semantics(
          key: ValueKey(track.trackId),
          checked: selected,
          child: InkWell(
            onTap: () => onToggle(track.trackId),
            child: Row(
              children: [
                const SizedBox(width: 16),
                Icon(
                  selected
                      ? Icons.radio_button_checked_rounded
                      : Icons.radio_button_unchecked_rounded,
                  size: 28,
                  // 未選取用偏淡的灰,選取後才上主題色。
                  color: selected ? scheme.primary : scheme.outlineVariant,
                ),
                Expanded(
                  // 點擊由整列的 InkWell 處理,曲目列本身不接 onTap。
                  child: TrackListTile(
                    track: track,
                    audio: audio,
                    contentPadding: const EdgeInsets.only(left: 14, right: 16),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
