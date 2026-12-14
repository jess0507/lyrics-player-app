import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:seek_player/features/music_list/models/track.dart';
import 'package:seek_player/features/tools/cover_editor_page.dart';
import 'package:seek_player/features/tools/models/tool_kind.dart';
import 'package:seek_player/features/tools/models/track_sort.dart';
import 'package:seek_player/features/tools/services/track_file_matcher.dart';
import 'package:seek_player/features/tools/tool_track_picker_page.dart';
import 'package:seek_player/features/tools/tools_page.dart';
import 'package:seek_player/features/tools/widgets/folder_menu_button.dart';
import 'package:seek_player/features/tools/widgets/track_picker_tile.dart';
import 'package:seek_player/features/tools/widgets/track_sort_option_tile.dart';
import 'package:seek_player/features/tools/widgets/track_sort_sheet.dart';
import 'package:seek_player/shared/format.dart';

import '../../helpers/fixtures.dart';
import '../../helpers/test_app.dart';

/// 工具的選曲頁:列出曲庫、資料夾 / 搜尋 / 排序,點曲目進該工具的編輯頁(不播放)。
/// 進編輯頁的案例都用「更改封面」:它的編輯頁最單純;歌詞的編輯頁留到播放器那批。
void main() {
  TestAppData library({List<Track>? tracks}) => TestAppData(
    tracks: tracks ?? sampleTracks,
    fileStats: sampleFileStats,
    playStats: samplePlayStats,
    playlists: samplePlaylists(),
  );

  String picker(ToolKind tool) => '/tools/${tool.name}';

  /// 選曲列的曲名,由上到下。
  List<String> pickerTitles(WidgetTester tester) => [
    for (final tile in tester.widgetList<TrackPickerTile>(
      find.byType(TrackPickerTile),
    ))
      tile.track.title,
  ];

  /// [trackId] 那一列。
  Finder row(String trackId) => find.byKey(ValueKey(trackId));

  Future<void> openSearch(WidgetTester tester) =>
      tapAndSettle(tester, iconButtonWithTooltip(l10n.music_search));

  group('顯示', () {
    testWidgets('標題為選擇音訊,列出整個曲庫(加入時間新到舊)', (tester) async {
      await pumpApp(tester, library(), location: picker(ToolKind.cover));

      expect(
        find.widgetWithText(AppBar, l10n.tools_select_audio),
        findsOneWidget,
      );
      expect(pickerTitles(tester), titlesByTimeAddedDesc);
    });

    testWidgets('每列第二行是「時長 | 大小 | 格式」,沒有時長的略過時長', (tester) async {
      await pumpApp(tester, library(), location: picker(ToolKind.cover));

      final duration = formatDuration(const Duration(seconds: 200));
      expect(
        find.descendant(
          of: row('a'),
          matching: find.text('$duration  |  1 B  |  MP3'),
        ),
        findsOneWidget,
      );
      expect(
        find.descendant(of: row('d'), matching: find.text('1 B  |  MP3')),
        findsOneWidget,
      );
    });

    testWidgets('曲庫為空時顯示沒有音樂,沒有工具列', (tester) async {
      await pumpApp(
        tester,
        library(tracks: const []),
        location: picker(ToolKind.cover),
      );

      expect(find.text(l10n.music_empty), findsOneWidget);
      expect(find.byType(FolderMenuButton), findsNothing);
    });

    testWidgets('曲庫還在載入時顯示讀取中', (tester) async {
      final loading = Completer<List<Track>>();
      await pumpApp(
        tester,
        TestAppData(libraryLoading: loading.future),
        location: picker(ToolKind.cover),
        settle: false,
      );
      await tester.pump();

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      expect(find.text(l10n.music_empty), findsNothing);

      loading.complete(sampleTracks);
      await tester.pumpAndSettle();
      expect(pickerTitles(tester), hasLength(sampleTracks.length));
    });

    testWidgets('「編輯歌詞」的資料夾按鈕開的是歌詞檔,其他工具選的是音檔', (tester) async {
      await pumpApp(tester, library(), location: picker(ToolKind.lyricsEdit));

      expect(iconButtonWithTooltip(l10n.lyrics_edit_open_file), findsOneWidget);
      expect(iconButtonWithTooltip(l10n.tools_pick_from_files), findsNothing);
    });

    testWidgets('「更改封面」的資料夾按鈕是從檔案挑選音檔', (tester) async {
      await pumpApp(tester, library(), location: picker(ToolKind.cover));

      expect(iconButtonWithTooltip(l10n.tools_pick_from_files), findsOneWidget);
      expect(iconButtonWithTooltip(l10n.lyrics_edit_open_file), findsNothing);
    });
  });

  group('搜尋', () {
    testWidgets('輸入關鍵字只列出符合的曲目', (tester) async {
      await pumpApp(tester, library(), location: picker(ToolKind.cover));

      await openSearch(tester);
      await enterTextAndSettle(tester, 'al');

      expect(pickerTitles(tester), ['Alpha']);
    });

    testWidgets('沒有符合的曲目時顯示找不到', (tester) async {
      await pumpApp(tester, library(), location: picker(ToolKind.cover));

      await openSearch(tester);
      await enterTextAndSettle(tester, 'zzz');

      expect(pickerTitles(tester), isEmpty);
      expect(find.text(l10n.playlist_search_no_result), findsOneWidget);
    });

    testWidgets('搜尋中按返回只關閉搜尋,回到完整清單', (tester) async {
      await pumpApp(tester, library(), location: picker(ToolKind.cover));

      await openSearch(tester);
      await enterTextAndSettle(tester, 'al');
      await tapAndSettle(tester, find.byType(BackButton));

      expect(find.byType(ToolTrackPickerPage), findsOneWidget);
      expect(find.byType(TextField), findsNothing);
      expect(pickerTitles(tester), titlesByTimeAddedDesc);
    });
  });

  group('資料夾', () {
    Future<void> openFolderMenu(WidgetTester tester) =>
        tapAndSettle(tester, find.byType(FolderMenuButton));

    testWidgets('預設為全部音訊;展開列出全部與各資料夾', (tester) async {
      await pumpApp(tester, library(), location: picker(ToolKind.cover));

      final button = tester.widget<FolderMenuButton>(
        find.byType(FolderMenuButton),
      );
      expect(button.selected, isNull);
      expect(button.totalCount, sampleTracks.length);
      expect(find.text(l10n.tools_all_audios), findsOneWidget);

      await openFolderMenu(tester);

      // 全部音訊 + rock / pop / jazz。
      expect(find.byType(MenuItemButton), findsNWidgets(4));
      for (final name in ['rock', 'pop', 'jazz']) {
        expect(find.widgetWithText(MenuItemButton, name), findsOneWidget);
      }
    });

    testWidgets('選資料夾:只列該資料夾的曲目,按鈕顯示資料夾名稱', (tester) async {
      await pumpApp(tester, library(), location: picker(ToolKind.cover));

      await openFolderMenu(tester);
      await tapAndSettle(tester, find.widgetWithText(MenuItemButton, 'rock'));

      expect(pickerTitles(tester), ['Alpha', 'Bravo']);
      expect(
        tester.widget<FolderMenuButton>(find.byType(FolderMenuButton)).selected,
        rockFolder,
      );
    });

    testWidgets('再選全部音訊回到完整清單', (tester) async {
      await pumpApp(tester, library(), location: picker(ToolKind.cover));

      await openFolderMenu(tester);
      await tapAndSettle(tester, find.widgetWithText(MenuItemButton, 'pop'));
      await openFolderMenu(tester);
      await tapAndSettle(
        tester,
        find.widgetWithText(MenuItemButton, l10n.tools_all_audios),
      );

      expect(pickerTitles(tester), titlesByTimeAddedDesc);
    });

    testWidgets('資料夾內再搜尋:兩個條件都要符合', (tester) async {
      await pumpApp(tester, library(), location: picker(ToolKind.cover));

      await openFolderMenu(tester);
      await tapAndSettle(tester, find.widgetWithText(MenuItemButton, 'pop'));
      await openSearch(tester);
      await enterTextAndSettle(tester, 'a');

      // pop 裡的 Charlie、Delta 都含 a;rock 的 Alpha、Bravo 不列。
      expect(pickerTitles(tester), ['Charlie', 'Delta']);
    });
  });

  group('排序', () {
    testWidgets('選名稱:清單改依名稱排,不影響「全部歌曲」記住的排序', (tester) async {
      final app = await pumpApp(
        tester,
        library(),
        location: picker(ToolKind.cover),
      );

      await tapAndSettle(tester, iconButtonWithTooltip(l10n.tools_sort_by));
      expect(find.byType(TrackSortSheet), findsOneWidget);
      await tapAndSettle(
        tester,
        find.widgetWithText(
          TrackSortOptionTile,
          TrackSortField.name.label(l10n),
        ),
      );

      expect(pickerTitles(tester), titlesByNameAsc);
      expect(app.prefs.getString(songsSortPrefKey), isNull);
    });
  });

  group('點曲目', () {
    testWidgets('進該工具的編輯頁,不播放', (tester) async {
      final app = await pumpApp(
        tester,
        library(),
        location: picker(ToolKind.cover),
      );

      await tapAndSettle(tester, row('b'));

      final editor = tester.widget<CoverEditorPage>(
        find.byType(CoverEditorPage),
      );
      expect(editor.trackId, 'b');
      expect(app.location, '/tools/cover/b');
      expect(find.widgetWithText(AppBar, l10n.cover_edit), findsOneWidget);
      expect(find.text('Bravo'), findsOneWidget);
      expect(app.playback.requests, isEmpty);
      expect(app.playback.playedTracks, isEmpty);
    });

    testWidgets('編輯頁取代選曲頁:返回直接回工具頁', (tester) async {
      await pumpApp(tester, library(), location: picker(ToolKind.cover));

      await tapAndSettle(tester, row('b'));
      expect(find.byType(ToolTrackPickerPage), findsNothing);

      await tapAndSettle(tester, find.byType(BackButton));

      expect(find.byType(CoverEditorPage), findsNothing);
      expect(find.byType(ToolsPage), findsOneWidget);
    });
  });

  group('從檔案挑選', () {
    Future<void> pickFile(WidgetTester tester) =>
        tapAndSettle(tester, iconButtonWithTooltip(l10n.tools_pick_from_files));

    testWidgets('取消選檔:留在選曲頁', (tester) async {
      final app = await pumpApp(
        tester,
        library(),
        location: picker(ToolKind.cover),
      );

      await pickFile(tester);

      expect(app.fileMatcher.pickCount, 1);
      expect(find.byType(ToolTrackPickerPage), findsOneWidget);
      expect(find.byType(SnackBar), findsNothing);
    });

    testWidgets('選到曲庫裡的曲目:直接進編輯頁', (tester) async {
      final app = await pumpApp(
        tester,
        library(),
        location: picker(ToolKind.cover),
      );
      app.fileMatcher.result = TrackFileFound(trackCharlie);

      await pickFile(tester);

      expect(
        tester.widget<CoverEditorPage>(find.byType(CoverEditorPage)).trackId,
        'c',
      );
      expect(find.text(l10n.tools_file_imported), findsNothing);
    });

    testWidgets('選到的檔案剛匯入曲庫:提示已匯入並進編輯頁', (tester) async {
      final app = await pumpApp(
        tester,
        library(),
        location: picker(ToolKind.cover),
      );
      app.fileMatcher.result = TrackFileFound(trackCharlie, imported: true);

      await pickFile(tester);

      expect(find.byType(CoverEditorPage), findsOneWidget);
      expect(find.text(l10n.tools_file_imported), findsOneWidget);
    });

    testWidgets('匯入失敗:提示失敗並留在選曲頁', (tester) async {
      final app = await pumpApp(
        tester,
        library(),
        location: picker(ToolKind.cover),
      );
      app.fileMatcher.result = const TrackFileImportFailed();

      await pickFile(tester);

      expect(find.text(l10n.tools_file_import_failed), findsOneWidget);
      expect(find.byType(ToolTrackPickerPage), findsOneWidget);
      expect(find.byType(CoverEditorPage), findsNothing);
    });
  });
}
