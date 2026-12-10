import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:seek_player/core/analytics/analytics_events.dart';
import 'package:seek_player/core/analytics/analytics_reporter.dart';
import 'package:seek_player/features/playlists/models/playlist_entity.dart';
import 'package:seek_player/features/playlists/playlist_detail_page.dart';
import 'package:seek_player/features/playlists/providers/sorted_playlists_provider.dart';
import 'package:seek_player/features/playlists/services/playlist_repository.dart';
import 'package:seek_player/features/playlists/widgets/new_playlist_card.dart';
import 'package:seek_player/features/playlists/widgets/playlist_list_item.dart';
import 'package:seek_player/features/playlists/widgets/playlist_name_dialog.dart';
import 'package:seek_player/l10n/app_localizations.dart';

/// 「媒體庫」分頁的播放清單區塊:使用者清單在前,我的最愛、最近播放等系統清單在後,
/// 可新增 / 重新命名 / 刪除其他使用者清單。
/// 可依建立時間 / 最近播放 / 名稱排序,排序會記在本機
/// (見 collectionSortProvider)。依建立時間排序時系統清單固定排在後面、
/// 順序不變;依最近播放 / 名稱排序則和使用者清單一起排
/// (由 sortedPlaylistsProvider 算好)。
///
/// 只有清單內容:頂欄、區塊切換列與排序按鈕由 LibraryPage 提供、各區塊共用。
class PlaylistsPage extends ConsumerStatefulWidget {
  const PlaylistsPage({super.key});

  @override
  ConsumerState<PlaylistsPage> createState() => _PlaylistsPageState();
}

class _PlaylistsPageState extends ConsumerState<PlaylistsPage> {
  Future<void> _create(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    final name = await showPlaylistNameDialog(
      context,
      title: l10n.playlist_new,
    );
    if (name == null) return;
    logAnalyticsAction(
      PlaylistAction.create,
      source: AnalyticsSource.playlists,
    );
    final id = await ref.read(playlistRepositoryProvider).create(name);
    if (!context.mounted) return;
    // 新建的清單是空的:進詳細頁後直接疊上「增加項目」頁,返回即回到
    // 這個清單(見 PlaylistDetailPage.openAddTracksOnOpen)。
    context.push(
      '/library/playlists/$id?${PlaylistDetailPage.addTracksQuery}=1',
    );
  }

  Future<void> _rename(
    BuildContext context,
    WidgetRef ref,
    PlaylistEntity playlist,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final name = await showPlaylistNameDialog(
      context,
      title: l10n.playlist_rename,
      initialName: playlist.name,
    );
    if (name == null) return;
    logAnalyticsAction(PlaylistAction.rename);
    await ref.read(playlistRepositoryProvider).rename(playlist.id, name);
  }

  Future<void> _delete(
    BuildContext context,
    WidgetRef ref,
    PlaylistEntity playlist,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.playlist_delete),
        content: Text(l10n.playlist_delete_confirm(playlist.name)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.common_cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.common_delete),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    logAnalyticsAction(PlaylistAction.delete);
    await ref.read(playlistRepositoryProvider).delete(playlist.id);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    // 排序(含系統清單要不要固定在後)在 provider 算好,這裡只負責畫。
    final playlists = ref.watch(
      sortedPlaylistsProvider(Localizations.localeOf(context)),
    );

    return _buildList(l10n, playlists);
  }

  Widget _buildList(AppLocalizations l10n, List<PlaylistEntity> playlists) {
    // 第一列固定是「新增播放清單」卡片,其後才是各清單。
    return ListView.builder(
      // 內容會延伸到半透明的底部導覽列後方,底部補上其高度,最後一列才不會被蓋住。
      padding: EdgeInsets.only(
        top: 4,
        bottom: 16 + MediaQuery.paddingOf(context).bottom,
      ),
      itemCount: playlists.length + 1,
      itemBuilder: (context, index) {
        if (index == 0) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: double.infinity,
                child: NewPlaylistCard(
                  label: l10n.playlist_new,
                  onTap: () => _create(context, ref),
                ),
              ),
              if (playlists.isEmpty)
                Padding(
                  padding: const EdgeInsets.all(32),
                  child: Text(l10n.playlists_empty),
                ),
            ],
          );
        }
        final playlist = playlists[index - 1];
        // 項目數與曲名預覽由每一列自己訂閱(見 PlaylistListItem)。
        return PlaylistListItem(
          key: ValueKey(playlist.id),
          playlist: playlist,
          onRename: () => _rename(context, ref, playlist),
          onDelete: () => _delete(context, ref, playlist),
          onTap: () => context.push('/library/playlists/${playlist.id}'),
        );
      },
    );
  }
}
