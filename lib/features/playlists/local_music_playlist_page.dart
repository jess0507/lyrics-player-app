import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:seek_player/features/library/library_section_sort.dart';
import 'package:seek_player/features/library/widgets/library_sort_button.dart';
import 'package:seek_player/features/music_list/models/track.dart';
import 'package:seek_player/features/music_list/providers/music_library.dart';
import 'package:seek_player/features/playlists/models/track_folder.dart';
import 'package:seek_player/features/playlists/playlist_search_page.dart';
import 'package:seek_player/features/playlists/widgets/local_music_track_list.dart';
import 'package:seek_player/gen/assets.gen.dart';
import 'package:seek_player/l10n/app_localizations.dart';
import 'package:seek_player/shared/widgets/svg_icon.dart';

/// 「媒體庫 › 資料夾」點進來的單一資料夾頁:只列 [folderPath] 這個目錄的曲目
/// (見 [LocalMusicTrackList]),頂欄顯示資料夾名稱與返回鍵,並可搜尋該資料夾
/// (開啟搜尋頁)、排序。排序每個資料夾各記各的(見 localMusicSortProvider)。
///
/// 「媒體庫」分頁根頁的本地音樂區塊不經這裡,由 LibraryPage 直接放
/// [LocalMusicTrackList],頂欄與排序按鈕與其他區塊共用。
class LocalMusicPlaylistPage extends ConsumerWidget {
  const LocalMusicPlaylistPage({super.key, required this.folderPath});

  /// 只顯示此目錄下的曲目。
  final String folderPath;

  /// 開啟搜尋頁,只搜尋這個資料夾。
  void _openFolderSearch(BuildContext context) {
    context.push(
      Uri(
        path: '/library/search',
        queryParameters: {PlaylistSearchPage.folderQuery: folderPath},
      ).toString(),
    );
  }

  /// 頂欄顯示的名稱:目錄的最後一段。
  static String _folderName(String path) =>
      path.isEmpty ? '/' : path.substring(path.lastIndexOf('/') + 1);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final hasTracks = ref.watch(
      musicLibraryProvider.select(
        (library) => (library.valueOrNull ?? const <Track>[]).any(
          (t) => TrackFolder.dirOf(t.filePath) == folderPath,
        ),
      ),
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _folderName(folderPath),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        // 清單為空時沒有東西可搜尋、可排序。重新掃描改由下拉清單觸發,
        // 頂欄不再放更多選單。
        actions: [
          if (hasTracks) ...[
            IconButton(
              tooltip: l10n.music_search,
              icon: SvgIcon(Assets.icon.search),
              onPressed: () => _openFolderSearch(context),
            ),
            LibrarySortButton(
              onPressed: () =>
                  editLocalMusicSort(context, ref, folderPath: folderPath),
            ),
          ],
        ],
      ),
      body: LocalMusicTrackList(folderPath: folderPath),
    );
  }
}
