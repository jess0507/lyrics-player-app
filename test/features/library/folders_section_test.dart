import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';

import 'package:seek_player/features/library/models/collection_sort.dart';
import 'package:seek_player/features/library/widgets/folder_card.dart';
import 'package:seek_player/features/library/widgets/library_sort_button.dart';
import 'package:seek_player/features/playlists/local_music_playlist_page.dart';
import 'package:seek_player/features/tools/widgets/track_sort_option_tile.dart';
import 'package:seek_player/shared/widgets/rescan_button.dart';

import '../../helpers/fixtures.dart';
import '../../helpers/test_app.dart';

/// 「媒體庫 › 資料夾」區塊:依目錄分組的卡片、排序、空狀態與點進資料夾。
void main() {
  TestAppData library({Map<String, Object> prefs = const {}}) => TestAppData(
    tracks: sampleTracks,
    fileStats: sampleFileStats,
    playStats: samplePlayStats,
    playlists: samplePlaylists(),
    // 一開始就停在資料夾區塊。
    prefs: {librarySectionPrefKey: librarySectionFolders, ...prefs},
  );

  /// 畫面上資料夾卡片的名稱,由上到下。
  List<String> folderNames(WidgetTester tester) => [
    for (final card in tester.widgetList<FolderCard>(find.byType(FolderCard)))
      card.folder.name,
  ];

  FolderCard card(WidgetTester tester, String name) =>
      tester.widget<FolderCard>(find.widgetWithText(FolderCard, name));

  Finder option(CollectionSortField field) =>
      find.widgetWithText(TrackSortOptionTile, field.label(l10n));

  Future<void> sortBy(WidgetTester tester, CollectionSortField field) async {
    await tapAndSettle(tester, find.byType(LibrarySortButton));
    await tapAndSettle(tester, option(field));
  }

  group('顯示', () {
    testWidgets('依曲目所在目錄分組,預設依名稱 A 到 Z', (tester) async {
      await pumpApp(tester, library());

      expect(folderNames(tester), ['jazz', 'pop', 'rock']);
    });

    testWidgets('卡片顯示曲目數與依曲名排序的前兩首', (tester) async {
      await pumpApp(tester, library());

      final rock = card(tester, 'rock');
      expect(rock.folder.path, rockFolder);
      expect(rock.folder.trackCount, 2);
      expect(rock.previewTitles, ['Alpha', 'Bravo']);

      final jazz = card(tester, 'jazz');
      expect(jazz.folder.trackCount, 1);
      expect(jazz.previewTitles, ['Echo']);
    });

    testWidgets('曲庫為空時顯示說明與重新掃描按鈕', (tester) async {
      final app = await pumpApp(
        tester,
        const TestAppData(
          prefs: {librarySectionPrefKey: librarySectionFolders},
        ),
      );

      expect(find.byType(FolderCard), findsNothing);
      expect(find.text(l10n.music_empty), findsOneWidget);

      app.library.rescanResult = sampleTracks;
      await tapAndSettle(tester, find.byType(RescanButton));

      expect(app.library.refreshCount, 1);
      expect(folderNames(tester), ['jazz', 'pop', 'rock']);
    });
  });

  group('排序', () {
    testWidgets('面板列出加入時間 / 最近播放 / 名稱,預設選中名稱', (tester) async {
      await pumpApp(tester, library());

      await tapAndSettle(tester, find.byType(LibrarySortButton));

      for (final field in CollectionSortField.forFolders) {
        expect(option(field), findsOneWidget, reason: field.name);
      }
      final name = tester.widget<TrackSortOptionTile>(
        option(CollectionSortField.name),
      );
      expect(name.selected, isTrue);
      expect(name.descending, isFalse);
    });

    testWidgets('加入時間:依資料夾內最新一首的加入時間,由新到舊', (tester) async {
      final app = await pumpApp(tester, library());

      await sortBy(tester, CollectionSortField.timeAdded);

      // rock 最新是 Alpha(1/5)、pop 是 Charlie(1/4)、jazz 是 Echo(1/2)。
      expect(folderNames(tester), ['rock', 'pop', 'jazz']);
      expect(app.prefs.getString(foldersSortPrefKey), 'timeAdded:desc');
    });

    testWidgets('名稱:再點一次反轉為 Z 到 A', (tester) async {
      await pumpApp(tester, library());

      await sortBy(tester, CollectionSortField.name);

      expect(folderNames(tester), ['rock', 'pop', 'jazz']);
    });

    testWidgets('最近播放:播過的在前,沒播過的維持名稱順序', (tester) async {
      await pumpApp(
        tester,
        library(
          prefs: {
            folderLastPlayedPrefKey: jsonEncode({
              popFolder: DateTime(2026, 3, 1).millisecondsSinceEpoch,
            }),
          },
        ),
      );

      await sortBy(tester, CollectionSortField.lastPlayed);

      expect(folderNames(tester), ['pop', 'jazz', 'rock']);
    });

    testWidgets('偏好設定已有紀錄時,開啟就照紀錄排', (tester) async {
      await pumpApp(tester, library(prefs: {foldersSortPrefKey: 'name:desc'}));

      expect(folderNames(tester), ['rock', 'pop', 'jazz']);
    });
  });

  testWidgets('點卡片進入該資料夾的曲目清單', (tester) async {
    await pumpApp(tester, library());

    await tapAndSettle(tester, find.text('pop'));

    final page = tester.widget<LocalMusicPlaylistPage>(
      find.byType(LocalMusicPlaylistPage),
    );
    expect(page.folderPath, popFolder);
  });
}
