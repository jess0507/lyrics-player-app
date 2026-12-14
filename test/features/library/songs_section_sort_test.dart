import 'package:flutter_test/flutter_test.dart';

import 'package:seek_player/features/library/widgets/library_sort_button.dart';
import 'package:seek_player/features/tools/models/track_sort.dart';
import 'package:seek_player/features/tools/widgets/track_sort_option_tile.dart';
import 'package:seek_player/features/tools/widgets/track_sort_sheet.dart';

import '../../helpers/fixtures.dart';
import '../../helpers/test_app.dart';

/// 「媒體庫 › 歌曲」區塊的排序:面板的選項、各欄位的排序結果、排序有記住。
void main() {
  TestAppData library({Map<String, Object> prefs = const {}}) => TestAppData(
    tracks: sampleTracks,
    fileStats: sampleFileStats,
    playStats: samplePlayStats,
    playlists: samplePlaylists(),
    prefs: prefs,
  );

  Future<void> openSortSheet(WidgetTester tester) =>
      tapAndSettle(tester, find.byType(LibrarySortButton));

  /// 排序面板裡 [field] 的那一列。
  Finder option(TrackSortField field) =>
      find.widgetWithText(TrackSortOptionTile, field.label(l10n));

  /// 開排序面板並點 [field]。
  Future<void> sortBy(WidgetTester tester, TrackSortField field) async {
    await openSortSheet(tester);
    await tapAndSettle(tester, option(field));
  }

  group('排序面板', () {
    testWidgets('列出加入時間 / 最近播放 / 播放次數 / 名稱 / 時長,沒有清單順序', (tester) async {
      await pumpApp(tester, library());

      await openSortSheet(tester);

      expect(find.byType(TrackSortSheet), findsOneWidget);
      expect(inSheet(find.text(l10n.tools_sort_by)), findsOneWidget);
      for (final field in TrackSortField.defaults) {
        expect(option(field), findsOneWidget, reason: field.name);
      }
      expect(option(TrackSortField.custom), findsNothing);
    });

    testWidgets('預設選中加入時間、方向為由新到舊', (tester) async {
      await pumpApp(tester, library());

      await openSortSheet(tester);

      TrackSortOptionTile tile(TrackSortField field) =>
          tester.widget<TrackSortOptionTile>(option(field));
      expect(tile(TrackSortField.timeAdded).selected, isTrue);
      expect(tile(TrackSortField.timeAdded).descending, isTrue);
      expect(tile(TrackSortField.name).selected, isFalse);
    });

    testWidgets('點選項後面板收起', (tester) async {
      await pumpApp(tester, library());

      await sortBy(tester, TrackSortField.name);

      expect(find.byType(TrackSortSheet), findsNothing);
    });

    testWidgets('沒選就關掉面板,排序不變', (tester) async {
      final app = await pumpApp(tester, library());

      await openSortSheet(tester);
      // 點面板以外的地方(畫面上緣)關掉。
      await tester.tapAt(const Offset(200, 20));
      await tester.pumpAndSettle();

      expect(find.byType(TrackSortSheet), findsNothing);
      expect(trackTitles(tester), titlesByTimeAddedDesc);
      expect(app.prefs.getString(songsSortPrefKey), isNull);
    });
  });

  group('排序結果', () {
    testWidgets('名稱:第一次點為 A 到 Z,再點一次反轉為 Z 到 A', (tester) async {
      await pumpApp(tester, library());

      await sortBy(tester, TrackSortField.name);
      expect(trackTitles(tester), titlesByNameAsc);

      await sortBy(tester, TrackSortField.name);
      expect(trackTitles(tester), titlesByNameDesc);
    });

    testWidgets('時長:由長到短,沒有時長的排最後', (tester) async {
      await pumpApp(tester, library());

      await sortBy(tester, TrackSortField.duration);

      expect(trackTitles(tester), titlesByDurationDesc);
    });

    testWidgets('播放次數:由多到少,沒播過的排最後', (tester) async {
      await pumpApp(tester, library());

      await sortBy(tester, TrackSortField.playCount);

      expect(trackTitles(tester), titlesByPlayCountDesc);
    });

    testWidgets('最近播放:由新到舊,沒播過的排最後', (tester) async {
      await pumpApp(tester, library());

      await sortBy(tester, TrackSortField.lastPlayed);

      expect(trackTitles(tester), titlesByLastPlayedDesc);
    });

    testWidgets('加入時間:再點一次反轉為由舊到新', (tester) async {
      await pumpApp(tester, library());

      await sortBy(tester, TrackSortField.timeAdded);

      expect(trackTitles(tester), titlesByTimeAddedDesc.reversed.toList());
    });

    testWidgets('排序後點曲目,播放佇列是排序後的順序', (tester) async {
      final app = await pumpApp(tester, library());

      await sortBy(tester, TrackSortField.name);
      await tapAndSettle(tester, find.text('Charlie'));

      final request = app.playback.requests.single;
      expect(request.titles, titlesByNameAsc);
      expect(request.index, titlesByNameAsc.indexOf('Charlie'));
    });
  });

  group('記住排序', () {
    testWidgets('選了排序後寫進偏好設定', (tester) async {
      final app = await pumpApp(tester, library());

      await sortBy(tester, TrackSortField.name);
      expect(app.prefs.getString(songsSortPrefKey), 'name:asc');

      await sortBy(tester, TrackSortField.duration);
      expect(app.prefs.getString(songsSortPrefKey), 'duration:desc');
    });

    testWidgets('偏好設定已有紀錄時,開啟就照紀錄排,面板也選中該欄位', (tester) async {
      await pumpApp(
        tester,
        library(prefs: {songsSortPrefKey: 'duration:asc'}),
      );

      expect(trackTitles(tester), titlesByDurationAsc);

      await openSortSheet(tester);
      final tile = tester.widget<TrackSortOptionTile>(
        option(TrackSortField.duration),
      );
      expect(tile.selected, isTrue);
      expect(tile.descending, isFalse);
    });

    testWidgets('紀錄毀損時回到預設排序', (tester) async {
      await pumpApp(tester, library(prefs: {songsSortPrefKey: 'bogus'}));

      expect(trackTitles(tester), titlesByTimeAddedDesc);
    });
  });
}
