import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:seek_player/features/library/providers/folder_last_played_controller.dart';
import 'package:seek_player/features/playlists/playlist_detail_page.dart';
import 'package:seek_player/features/playlists/playlist_search_page.dart';
import 'package:seek_player/features/playlists/widgets/playlist_search_result_card.dart';
import 'package:seek_player/features/playlists/widgets/playlist_search_section_header.dart';
import 'package:seek_player/features/playlists/widgets/search_lyrics_online_card.dart';
import 'package:seek_player/shared/widgets/sheet_action_tile.dart';
import 'package:seek_player/shared/widgets/track_list_tile.dart';

import '../../helpers/fixtures.dart';
import '../../helpers/test_app.dart';

/// 從媒體庫 / 資料夾 / 單一播放清單進入的搜尋頁:搜尋範圍、結果、播放與長按。
/// (底部導覽的「搜尋」分頁另見 search_tab_test.dart。)
void main() {
  TestAppData library() => TestAppData(
    tracks: sampleTracks,
    fileStats: sampleFileStats,
    playStats: samplePlayStats,
    playlists: samplePlaylists(),
  );

  const librarySearch = '/library/search';
  String folderSearch(String path) => Uri(
    path: '/library/search',
    queryParameters: {PlaylistSearchPage.folderQuery: path},
  ).toString();
  String playlistSearch(int id) => '/library/playlists/$id/search';

  /// 起 app、進 [location] 的搜尋頁並輸入 [query]。
  Future<TestApp> searchAt(
    WidgetTester tester,
    String location,
    String query,
  ) async {
    final app = await pumpApp(tester, library(), location: location);
    await enterTextAndSettle(tester, query);
    return app;
  }

  /// 搜尋結果裡 [trackId] 那一列。
  Finder result(String trackId) => find.byKey(ValueKey(trackId));

  List<String> sectionTitles(WidgetTester tester) => [
    for (final header in tester.widgetList<PlaylistSearchSectionHeader>(
      find.byType(PlaylistSearchSectionHeader),
    ))
      header.title,
  ];

  List<String> sheetLabels(WidgetTester tester) => [
    for (final tile in tester.widgetList<SheetActionTile>(
      inSheet(find.byType(SheetActionTile)),
    ))
      tile.label,
  ];

  group('提示', () {
    testWidgets('還沒輸入時顯示提示,沒有結果', (tester) async {
      await pumpApp(tester, library(), location: librarySearch);

      expect(find.text(l10n.playlist_search_hint), findsOneWidget);
      expect(find.byType(TrackListTile), findsNothing);
    });

    testWidgets('沒有符合的結果時顯示找不到', (tester) async {
      await searchAt(tester, librarySearch, 'zzz');

      expect(find.text(l10n.playlist_search_no_result), findsOneWidget);
      expect(find.byType(TrackListTile), findsNothing);
      // 線上找歌詞只在搜尋分頁提供。
      expect(find.byType(SearchLyricsOnlineCard), findsNothing);
    });
  });

  group('搜尋整個媒體庫', () {
    testWidgets('比對曲名,不分大小寫,並把關鍵字交給每一列標示', (tester) async {
      await searchAt(tester, librarySearch, 'AL');

      expect(trackTitles(tester), ['Alpha']);
      expect(sectionTitles(tester), [l10n.library_songs]);
      expect(tester.widget<TrackListTile>(result('a')).highlight, 'AL');
    });

    testWidgets('也比對歌手', (tester) async {
      await searchAt(tester, librarySearch, 'yan');

      expect(trackTitles(tester), ['Charlie']);
    });

    testWidgets('結果依曲庫的順序', (tester) async {
      await searchAt(tester, librarySearch, 'a');

      // 標題含 a 的:Charlie、Alpha、Bravo、Delta(Echo 與其歌手都沒有 a)。
      expect(trackTitles(tester), ['Charlie', 'Alpha', 'Bravo', 'Delta']);
    });

    testWidgets('另外列出名稱符合的播放清單與項目數', (tester) async {
      await searchAt(tester, librarySearch, 'road');

      expect(sectionTitles(tester), [l10n.tab_playlists]);
      final card = tester.widget<PlaylistSearchResultCard>(
        find.byType(PlaylistSearchResultCard),
      );
      expect(card.name, 'Road trip');
      expect(card.count, 3);
    });

    testWidgets('歌曲與播放清單都有符合時,歌曲在前', (tester) async {
      // 曲名 Bravo、Charlie 與清單 Road trip、Workout… 都含 r。
      await searchAt(tester, librarySearch, 'r');

      expect(sectionTitles(tester), [l10n.library_songs, l10n.tab_playlists]);
    });

    testWidgets('系統清單以在地化名稱比對', (tester) async {
      await searchAt(tester, librarySearch, l10n.playlist_favorites);

      final card = tester.widget<PlaylistSearchResultCard>(
        find.byType(PlaylistSearchResultCard),
      );
      expect(card.name, l10n.playlist_favorites);
      expect(card.count, 1);
    });

    testWidgets('點播放清單進入它的詳細頁', (tester) async {
      await searchAt(tester, librarySearch, 'road');

      await tapAndSettle(tester, find.byType(PlaylistSearchResultCard));

      expect(
        tester
            .widget<PlaylistDetailPage>(find.byType(PlaylistDetailPage))
            .playlistId,
        roadTripId,
      );
    });

    testWidgets('不記搜尋紀錄(只有搜尋分頁才記)', (tester) async {
      final app = await searchAt(tester, librarySearch, 'al');

      await tapAndSettle(tester, result('a'));

      expect(app.prefs.getStringList(searchHistoryPrefKey), isNull);
    });
  });

  group('搜尋範圍', () {
    testWidgets('播放清單內搜尋只找該清單的曲目,不列播放清單', (tester) async {
      await searchAt(tester, playlistSearch(roadTripId), 'a');

      // Delta 也含 a,但不在 Road trip 裡。
      expect(trackTitles(tester), ['Charlie', 'Alpha', 'Bravo']);
      expect(find.byType(PlaylistSearchResultCard), findsNothing);
    });

    testWidgets('資料夾內搜尋只找該資料夾的曲目,不列播放清單', (tester) async {
      await searchAt(tester, folderSearch(popFolder), 'a');

      expect(trackTitles(tester), ['Charlie', 'Delta']);
      expect(find.byType(PlaylistSearchResultCard), findsNothing);
    });

    testWidgets('最近播放內搜尋找的是播放紀錄', (tester) async {
      await searchAt(tester, playlistSearch(recentlyPlayedId), 'a');

      // 播放紀錄只有 Bravo、Alpha。
      expect(trackTitles(tester), ['Bravo', 'Alpha']);
    });
  });

  group('播放', () {
    testWidgets('點結果播放該曲目', (tester) async {
      final app = await searchAt(tester, librarySearch, 'a');

      await tapAndSettle(tester, result('b'));

      expect([for (final t in app.playback.playedTracks) t.title], ['Bravo']);
      expect(app.playback.requests, isEmpty);
    });

    testWidgets('播放全部:以搜尋結果為佇列從第一首開始', (tester) async {
      final app = await searchAt(tester, librarySearch, 'a');

      await tapAndSettle(tester, find.text(l10n.playlist_play_all));

      final request = app.playback.requests.single;
      expect(request.titles, ['Charlie', 'Alpha', 'Bravo', 'Delta']);
      expect(request.index, 0);
    });

    testWidgets('播放清單內搜尋後播放,記下清單的最近播放時間', (tester) async {
      final app = await searchAt(tester, playlistSearch(roadTripId), 'al');

      await tapAndSettle(tester, result('a'));

      expect(app.playlists.byId(roadTripId)!.lastPlayedAt, isNotNull);
    });

    testWidgets('資料夾內搜尋後播放,記下資料夾的最近播放', (tester) async {
      final app = await searchAt(tester, folderSearch(popFolder), 'del');

      await tapAndSettle(tester, result('d'));

      expect(app.container.read(folderLastPlayedProvider).keys, [popFolder]);
    });
  });

  group('操作表單', () {
    testWidgets('媒體庫搜尋:長按沒有從清單移除', (tester) async {
      await searchAt(tester, librarySearch, 'al');

      await longPressAndSettle(tester, result('a'));

      expect(sheetLabels(tester), [
        l10n.playlist_add_to_favorites,
        l10n.playlist_add_to,
        l10n.music_track_info,
      ]);
    });

    testWidgets('列尾的更多鍵開同一個表單', (tester) async {
      await searchAt(tester, librarySearch, 'al');

      await tapAndSettle(
        tester,
        find.descendant(
          of: result('a'),
          matching: find.byIcon(Icons.more_vert_rounded),
        ),
      );

      expect(inSheet(find.text('Alpha')), findsOneWidget);
      expect(sheetLabels(tester), hasLength(3));
    });

    testWidgets('播放清單內搜尋:可從清單移除,移除後結果跟著消失', (tester) async {
      final app = await searchAt(tester, playlistSearch(roadTripId), 'a');

      await longPressAndSettle(tester, result('a'));
      expect(sheetLabels(tester), contains(l10n.playlist_remove_track));

      await tapAndSettle(tester, find.text(l10n.playlist_remove_track));

      expect(trackTitles(tester), ['Charlie', 'Bravo']);
      expect(app.playlists.byId(roadTripId)!.trackIds, ['c', 'gone', 'b']);
    });

    testWidgets('最近播放內搜尋:沒有從清單移除', (tester) async {
      await searchAt(tester, playlistSearch(recentlyPlayedId), 'al');

      await longPressAndSettle(tester, result('a'));

      expect(sheetLabels(tester), isNot(contains(l10n.playlist_remove_track)));
    });
  });
}
