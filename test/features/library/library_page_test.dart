import 'package:flutter_test/flutter_test.dart';

import 'package:seek_player/features/library/widgets/collection_sort_sheet.dart';
import 'package:seek_player/features/library/widgets/folder_card.dart';
import 'package:seek_player/features/library/widgets/library_section_tabs.dart';
import 'package:seek_player/features/library/widgets/library_sort_button.dart';
import 'package:seek_player/features/playlists/widgets/playlist_card.dart';
import 'package:seek_player/features/tools/widgets/track_sort_sheet.dart';
import 'package:seek_player/shared/widgets/track_list_tile.dart';

import '../../helpers/fixtures.dart';
import '../../helpers/test_app.dart';

/// 「媒體庫」外框:區塊 tag 的切換、記住上次的區塊、排序按鈕對應目前的區塊。
void main() {
  TestAppData library({Map<String, Object> prefs = const {}}) => TestAppData(
    tracks: sampleTracks,
    fileStats: sampleFileStats,
    playStats: samplePlayStats,
    playlists: samplePlaylists(),
    prefs: prefs,
  );

  /// 區塊切換列上文字為 [label] 的 tag。
  Finder tab(String label) => find.descendant(
    of: find.byType(LibrarySectionTabs),
    matching: find.text(label),
  );

  /// 點區塊 tag。畫面窄時後面的 tag 會被右側固定的排序按鈕蓋住,先捲出來再點。
  Future<void> selectTab(WidgetTester tester, String label) async {
    await tester.ensureVisible(tab(label));
    await tester.pumpAndSettle();
    await tapAndSettle(tester, tab(label));
  }

  group('區塊切換', () {
    testWidgets('顯示歌曲 / 播放清單 / 資料夾三個 tag,預設停在歌曲', (tester) async {
      await pumpApp(tester, library());

      expect(tab(l10n.library_songs), findsOneWidget);
      expect(tab(l10n.tab_playlists), findsOneWidget);
      expect(tab(l10n.library_folders), findsOneWidget);
      expect(find.byType(TrackListTile), findsWidgets);
      expect(find.byType(PlaylistCard), findsNothing);
      expect(find.byType(FolderCard), findsNothing);
    });

    testWidgets('點播放清單 tag 切到播放清單,並記進偏好設定', (tester) async {
      final app = await pumpApp(tester, library());

      await selectTab(tester, l10n.tab_playlists);

      expect(find.byType(PlaylistCard), findsWidgets);
      expect(
        app.prefs.getString(librarySectionPrefKey),
        librarySectionPlaylists,
      );
    });

    testWidgets('點資料夾 tag 切到資料夾,並記進偏好設定', (tester) async {
      final app = await pumpApp(tester, library());

      await selectTab(tester, l10n.library_folders);

      expect(find.byType(FolderCard), findsWidgets);
      expect(app.prefs.getString(librarySectionPrefKey), librarySectionFolders);
    });

    testWidgets('偏好設定記的是播放清單時,開啟就停在播放清單', (tester) async {
      await pumpApp(
        tester,
        library(prefs: {librarySectionPrefKey: librarySectionPlaylists}),
      );

      expect(find.byType(PlaylistCard), findsWidgets);
      expect(find.byType(TrackListTile), findsNothing);
    });

    testWidgets('偏好設定的值毀損時回到歌曲', (tester) async {
      await pumpApp(tester, library(prefs: {librarySectionPrefKey: 'bogus'}));

      expect(find.byType(TrackListTile), findsWidgets);
    });
  });

  group('排序按鈕', () {
    Future<void> openSort(WidgetTester tester) =>
        tapAndSettle(tester, find.byType(LibrarySortButton));

    testWidgets('各區塊共用同一顆排序按鈕', (tester) async {
      await pumpApp(tester, library());

      expect(find.byType(LibrarySortButton), findsOneWidget);
      await selectTab(tester, l10n.tab_playlists);
      expect(find.byType(LibrarySortButton), findsOneWidget);
    });

    testWidgets('歌曲區塊開曲目排序面板', (tester) async {
      await pumpApp(tester, library());

      await openSort(tester);

      expect(find.byType(TrackSortSheet), findsOneWidget);
      expect(find.byType(CollectionSortSheet), findsNothing);
    });

    testWidgets('播放清單區塊開播放清單排序面板', (tester) async {
      await pumpApp(tester, library());

      await selectTab(tester, l10n.tab_playlists);
      await openSort(tester);

      expect(find.byType(CollectionSortSheet), findsOneWidget);
      expect(
        inSheet(find.text(l10n.library_sort_playlists_title)),
        findsOneWidget,
      );
    });

    testWidgets('資料夾區塊開資料夾排序面板', (tester) async {
      await pumpApp(tester, library());

      await selectTab(tester, l10n.library_folders);
      await openSort(tester);

      expect(find.byType(CollectionSortSheet), findsOneWidget);
      expect(
        inSheet(find.text(l10n.library_sort_folders_title)),
        findsOneWidget,
      );
    });
  });
}
