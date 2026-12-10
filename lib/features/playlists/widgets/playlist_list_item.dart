import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:seek_player/features/playlists/models/playlist_display_name.dart';
import 'package:seek_player/features/playlists/models/playlist_entity.dart';
import 'package:seek_player/features/playlists/providers/playlist_preview_provider.dart';
import 'package:seek_player/features/playlists/widgets/playlist_actions_sheet.dart';
import 'package:seek_player/features/playlists/widgets/playlist_card.dart';
import 'package:seek_player/features/playlists/widgets/playlist_type_icon.dart';
import 'package:seek_player/l10n/app_localizations.dart';

/// 「媒體庫 › 播放清單」列表中的一列:把 [playlist] 接上它的內容摘要
/// (playlistPreviewProvider)後交給 [PlaylistCard] 畫。
///
/// 每一列各自訂閱自己的摘要:某個清單的曲目變動時只有那一列重建,
/// 不會讓整個列表重建。
class PlaylistListItem extends ConsumerWidget {
  const PlaylistListItem({
    super.key,
    required this.playlist,
    required this.onTap,
    required this.onRename,
    required this.onDelete,
  });

  final PlaylistEntity playlist;
  final VoidCallback onTap;

  /// 重新命名 / 刪除;系統清單不能改,不會被呼叫。
  final VoidCallback onRename;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    final preview = ref.watch(playlistPreviewProvider(playlist.id));
    final name = playlistDisplayName(playlist, l10n);
    final editable = !playlist.isSystem;
    return PlaylistCard(
      name: name,
      count: preview.count,
      previewTitles: preview.titles,
      // 「書籤」不是曲目,沒有書籤時不套用「沒有歌曲」的說明。
      emptyLabel: playlist.isBookmarks ? null : l10n.playlist_track_count(0),
      icon: playlistTypeIcon(playlist, scheme),
      onRename: editable ? onRename : null,
      onDelete: editable ? onDelete : null,
      // 長按開操作表單(重新命名 / 刪除);系統清單不能改,不開。
      onLongPress: editable
          ? () => showPlaylistActionsSheet(
              context,
              name: name,
              onRename: onRename,
              onDelete: onDelete,
            )
          : null,
      onTap: onTap,
    );
  }
}
