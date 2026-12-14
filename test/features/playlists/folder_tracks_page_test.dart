import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:seek_player/features/library/folders_page.dart';
import 'package:seek_player/features/library/providers/folder_last_played_controller.dart';
import 'package:seek_player/features/library/widgets/library_sort_button.dart';
import 'package:seek_player/features/tools/models/track_sort.dart';
import 'package:seek_player/features/tools/widgets/track_sort_option_tile.dart';
import 'package:seek_player/shared/widgets/rescan_button.dart';
import 'package:seek_player/shared/widgets/sheet_action_tile.dart';
import 'package:seek_player/shared/widgets/track_list_tile.dart';

import '../../helpers/fixtures.dart';
import '../../helpers/test_app.dart';

/// 「媒體庫 › 資料夾」點進去的單一資料夾頁:只列該資料夾的曲目,排序各記各的。
void main() {
  TestAppData library({Map<String, Object> prefs = const {}}) => TestAppData(
    tracks: sampleTracks,
    fileStats: sampleFileStats,
    playStats: samplePlayStats,
    playlists: samplePlaylists(),
    prefs: prefs,
  );

  String folder(String path) => FoldersPage.folderLocation(path);

  Future<void> sortBy(WidgetTester tester, TrackSortField field) async {
    await tapAndSettle(tester, find.byType(LibrarySortButton));
    await tapAndSettle(
      tester,
      find.widgetWithText(TrackSortOptionTile, field.label(l10n)),
    );
  }

  group('顯示', () {
    testWidgets('頂欄是資料夾名稱,只列這個資料夾的曲目(加入時間新到舊)', (tester) async {
      await pumpApp(tester, library(), location: folder(rockFolder));

      expect(find.widgetWithText(AppBar, 'rock'), findsOneWidget);
      expect(trackTitles(tester), ['Alpha', 'Bravo']);
    });

    testWidgets('資料夾沒有曲目時顯示空狀態,沒有排序按鈕', (tester) async {
      final app = await pumpApp(
        tester,
        library(),
        location: folder('/music/none'),
      );

      expect(find.byType(TrackListTile), findsNothing);
      expect(find.text(l10n.music_empty), findsOneWidget);
      expect(find.byType(RescanButton), findsOneWidget);
      expect(find.byType(LibrarySortButton), findsNothing);
      // 資料夾頁不會自動重新掃描。
      expect(app.library.refreshCount, 0);
    });
  });

  group('排序', () {
    testWidgets('選播放次數:只重排這個資料夾,並記在這個資料夾的設定', (tester) async {
      final app = await pumpApp(
        tester,
        library(),
        location: folder(rockFolder),
      );

      await sortBy(tester, TrackSortField.playCount);

      // Bravo 播了 5 次、Alpha 1 次。
      expect(trackTitles(tester), ['Bravo', 'Alpha']);
      expect(
        app.prefs.getString(folderSortPrefKey(rockFolder)),
        'playCount:desc',
      );
      // 「全部歌曲」與其他資料夾的排序不受影響。
      expect(app.prefs.getString(songsSortPrefKey), isNull);
      expect(app.prefs.getString(folderSortPrefKey(popFolder)), isNull);
    });

    testWidgets('這個資料夾記了排序時,進頁就照紀錄排', (tester) async {
      await pumpApp(
        tester,
        library(prefs: {folderSortPrefKey(rockFolder): 'duration:asc'}),
        location: folder(rockFolder),
      );

      // Bravo 100s、Alpha 200s。
      expect(trackTitles(tester), ['Bravo', 'Alpha']);
    });

    testWidgets('「全部歌曲」記的排序不套用到資料夾', (tester) async {
      await pumpApp(
        tester,
        library(prefs: {songsSortPrefKey: 'duration:asc'}),
        location: folder(rockFolder),
      );

      expect(trackTitles(tester), ['Alpha', 'Bravo']);
    });
  });

  group('播放', () {
    testWidgets('點曲目:佇列只有這個資料夾的曲目,並記下資料夾的最近播放', (tester) async {
      final app = await pumpApp(
        tester,
        library(),
        location: folder(rockFolder),
      );
      expect(app.container.read(folderLastPlayedProvider), isEmpty);

      await tapAndSettle(tester, find.text('Bravo'));

      final request = app.playback.requests.single;
      expect(request.titles, ['Alpha', 'Bravo']);
      expect(request.index, 1);
      expect(app.container.read(folderLastPlayedProvider).keys, [rockFolder]);
      expect(
        app.prefs.getString(folderLastPlayedPrefKey),
        contains(rockFolder),
      );
    });
  });

  testWidgets('長按曲目開操作表單:我的最愛 / 加入播放清單 / 曲目資訊', (tester) async {
    await pumpApp(tester, library(), location: folder(rockFolder));

    await longPressAndSettle(tester, find.text('Alpha'));

    expect(inSheet(find.text('Alpha')), findsOneWidget);
    expect(
      [
        for (final tile in tester.widgetList<SheetActionTile>(
          inSheet(find.byType(SheetActionTile)),
        ))
          tile.label,
      ],
      [
        l10n.playlist_add_to_favorites,
        l10n.playlist_add_to,
        l10n.music_track_info,
      ],
    );
  });
}
