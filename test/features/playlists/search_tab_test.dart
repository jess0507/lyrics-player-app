import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:seek_player/features/playlists/playlist_detail_page.dart';
import 'package:seek_player/features/playlists/playlist_search_page.dart';
import 'package:seek_player/features/playlists/widgets/playlist_search_result_card.dart';
import 'package:seek_player/features/playlists/widgets/search_history_section.dart';
import 'package:seek_player/features/playlists/widgets/search_lyrics_online_card.dart';
import 'package:seek_player/shared/widgets/dialog_action_button.dart';
import 'package:seek_player/shared/widgets/track_list_tile.dart';

import '../../helpers/fixtures.dart';
import '../../helpers/test_app.dart';

/// 底部導覽的「搜尋」分頁:搜尋紀錄、歌曲與播放清單的結果、線上找歌詞的入口。
/// (線上歌詞的搜尋結果需要假的 LRCLIB client,之後再補。)
void main() {
  TestAppData library({List<String>? history}) => TestAppData(
    tracks: sampleTracks,
    fileStats: sampleFileStats,
    playStats: samplePlayStats,
    playlists: samplePlaylists(),
    prefs: {searchHistoryPrefKey: ?history},
  );

  Future<TestApp> openTab(WidgetTester tester, {List<String>? history}) =>
      pumpApp(
        tester,
        library(history: history),
        location: PlaylistSearchPage.searchTabPath,
      );

  String fieldText(WidgetTester tester) =>
      tester.widget<TextField>(find.byType(TextField)).controller!.text;

  group('還沒輸入', () {
    testWidgets('沒有搜尋紀錄時顯示提示;搜尋欄說明能搜什麼,沒有返回鍵', (tester) async {
      await openTab(tester);

      expect(find.text(l10n.search_tab_hint), findsOneWidget);
      expect(find.byType(SearchHistorySection), findsNothing);
      expect(
        tester.widget<TextField>(find.byType(TextField)).decoration!.hintText,
        l10n.search_tab_field_hint,
      );
      expect(find.byType(BackButton), findsNothing);
    });

    testWidgets('有搜尋紀錄時列出紀錄,新的在前', (tester) async {
      await openTab(tester, history: ['alpha', 'road']);

      expect(find.text(l10n.search_history), findsOneWidget);
      final section = tester.widget<SearchHistorySection>(
        find.byType(SearchHistorySection),
      );
      expect(section.keywords, ['alpha', 'road']);
      expect(find.text(l10n.search_tab_hint), findsNothing);
    });

    testWidgets('點紀錄:關鍵字填回搜尋欄並搜尋,該筆移到最前面', (tester) async {
      final app = await openTab(tester, history: ['alpha', 'road']);

      await tapAndSettle(tester, find.text('road'));

      expect(fieldText(tester), 'road');
      expect(
        tester
            .widget<PlaylistSearchResultCard>(
              find.byType(PlaylistSearchResultCard),
            )
            .name,
        'Road trip',
      );
      expect(app.prefs.getStringList(searchHistoryPrefKey), ['road', 'alpha']);
    });

    testWidgets('清除搜尋紀錄:確認後回到提示', (tester) async {
      final app = await openTab(tester, history: ['alpha', 'road']);

      await tapAndSettle(
        tester,
        iconButtonWithTooltip(l10n.search_history_clear),
      );
      expect(
        inDialog(find.text(l10n.search_history_clear_confirm)),
        findsOneWidget,
      );
      await tapAndSettle(
        tester,
        find.widgetWithText(DialogActionButton, l10n.common_delete),
      );

      expect(find.byType(SearchHistorySection), findsNothing);
      expect(find.text(l10n.search_tab_hint), findsOneWidget);
      expect(app.prefs.getStringList(searchHistoryPrefKey), isNull);
    });

    testWidgets('清除時按取消:紀錄還在', (tester) async {
      final app = await openTab(tester, history: ['alpha', 'road']);

      await tapAndSettle(
        tester,
        iconButtonWithTooltip(l10n.search_history_clear),
      );
      await tapAndSettle(
        tester,
        find.widgetWithText(DialogActionButton, l10n.common_cancel),
      );

      expect(find.byType(SearchHistorySection), findsOneWidget);
      expect(app.prefs.getStringList(searchHistoryPrefKey), ['alpha', 'road']);
    });
  });

  group('搜尋結果', () {
    testWidgets('輸入後最上面是線上找歌詞的入口,其下列出符合的歌曲', (tester) async {
      await openTab(tester);

      await enterTextAndSettle(tester, 'al');

      final card = tester.widget<SearchLyricsOnlineCard>(
        find.byType(SearchLyricsOnlineCard),
      );
      expect(card.keyword, 'al');
      expect(trackTitles(tester), ['Alpha']);
      expect(
        tester.getTopLeft(find.byType(SearchLyricsOnlineCard)).dy,
        lessThan(tester.getTopLeft(find.byType(TrackListTile)).dy),
      );
    });

    testWidgets('也列出名稱符合的播放清單', (tester) async {
      await openTab(tester);

      await enterTextAndSettle(tester, 'work');

      final card = tester.widget<PlaylistSearchResultCard>(
        find.byType(PlaylistSearchResultCard),
      );
      expect(card.name, 'Workout');
      expect(card.count, 0);
    });

    testWidgets('本機沒有符合的結果:顯示找不到,仍提供線上找歌詞', (tester) async {
      await openTab(tester);

      await enterTextAndSettle(tester, 'zzz');

      expect(find.text(l10n.playlist_search_no_result), findsOneWidget);
      expect(find.byType(SearchLyricsOnlineCard), findsOneWidget);
      expect(find.byType(TrackListTile), findsNothing);
    });

    testWidgets('清空搜尋欄回到還沒輸入的畫面', (tester) async {
      await openTab(tester);

      await enterTextAndSettle(tester, 'al');
      await enterTextAndSettle(tester, '');

      expect(find.byType(TrackListTile), findsNothing);
      expect(find.text(l10n.search_tab_hint), findsOneWidget);
    });
  });

  group('搜尋紀錄的記錄時機', () {
    testWidgets('只打字不記', (tester) async {
      final app = await openTab(tester);

      await enterTextAndSettle(tester, 'al');

      expect(app.prefs.getStringList(searchHistoryPrefKey), isNull);
    });

    testWidgets('點歌曲結果:播放並記下關鍵字', (tester) async {
      final app = await openTab(tester);

      await enterTextAndSettle(tester, 'al');
      await tapAndSettle(tester, find.byKey(const ValueKey('a')));

      expect([for (final t in app.playback.playedTracks) t.title], ['Alpha']);
      expect(app.prefs.getStringList(searchHistoryPrefKey), ['al']);
    });

    testWidgets('按鍵盤的搜尋鍵(本機有結果):記下關鍵字,留在本機結果', (tester) async {
      final app = await openTab(tester);

      await enterTextAndSettle(tester, 'al');
      await tester.testTextInput.receiveAction(TextInputAction.search);
      await tester.pumpAndSettle();

      expect(app.prefs.getStringList(searchHistoryPrefKey), ['al']);
      expect(trackTitles(tester), ['Alpha']);
    });

    testWidgets('重複的關鍵字不分大小寫只留一筆,移到最前面', (tester) async {
      final app = await openTab(tester, history: ['road', 'AL']);

      await enterTextAndSettle(tester, 'al');
      await tapAndSettle(tester, find.byKey(const ValueKey('a')));

      expect(app.prefs.getStringList(searchHistoryPrefKey), ['al', 'road']);
    });

    testWidgets('點播放清單結果:記下關鍵字並切到媒體庫開啟該清單', (tester) async {
      final app = await openTab(tester);

      await enterTextAndSettle(tester, 'work');
      await tapAndSettle(tester, find.byType(PlaylistSearchResultCard));

      expect(app.prefs.getStringList(searchHistoryPrefKey), ['work']);
      expect(
        tester
            .widget<PlaylistDetailPage>(find.byType(PlaylistDetailPage))
            .playlistId,
        workoutId,
      );
    });
  });
}
