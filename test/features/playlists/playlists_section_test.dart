import 'package:flutter_test/flutter_test.dart';

import 'package:seek_player/features/playlists/models/playlist_entity.dart';
import 'package:seek_player/features/playlists/playlist_detail_page.dart';
import 'package:seek_player/features/playlists/widgets/new_playlist_card.dart';
import 'package:seek_player/features/playlists/widgets/playlist_card.dart';

import '../../helpers/fixtures.dart';
import '../../helpers/test_app.dart';

/// 「媒體庫 › 播放清單」區塊的列表顯示:順序、系統清單、項目數與曲名預覽。
void main() {
  TestAppData library({List<PlaylistEntity>? playlists}) => TestAppData(
    tracks: sampleTracks,
    fileStats: sampleFileStats,
    playStats: samplePlayStats,
    playlists: playlists ?? samplePlaylists(),
    // 一開始就停在播放清單區塊。
    prefs: const {librarySectionPrefKey: librarySectionPlaylists},
  );

  /// 畫面上清單卡片的名稱,由上到下。
  List<String> cardNames(WidgetTester tester) => [
    for (final card in tester.widgetList<PlaylistCard>(
      find.byType(PlaylistCard),
    ))
      card.name,
  ];

  /// 名稱為 [name] 的清單卡片。
  PlaylistCard card(WidgetTester tester, String name) =>
      tester.widget<PlaylistCard>(find.widgetWithText(PlaylistCard, name));

  group('列表', () {
    testWidgets('第一列是新增播放清單卡片', (tester) async {
      await pumpApp(tester, library());

      expect(find.byType(NewPlaylistCard), findsOneWidget);
      expect(find.text(l10n.playlist_new), findsOneWidget);
      expect(
        tester.getTopLeft(find.byType(NewPlaylistCard)).dy,
        lessThan(tester.getTopLeft(find.byType(PlaylistCard).first).dy),
      );
    });

    testWidgets('預設順序:使用者清單(新到舊)在前,系統清單在後', (tester) async {
      await pumpApp(tester, library());

      expect(cardNames(tester), [
        'Workout',
        'Road trip',
        l10n.playlist_favorites,
        l10n.playlist_recently_played,
        l10n.playlist_with_lyrics,
        l10n.output_bookmarks,
      ]);
    });

    testWidgets('系統清單顯示在地化名稱,不是資料裡存的名稱', (tester) async {
      await pumpApp(tester, library());

      // fixtures 裡最近播放存的名稱是 'Recently Played'。
      expect(find.text('Recently Played'), findsNothing);
      expect(find.text(l10n.playlist_recently_played), findsOneWidget);
    });

    testWidgets('沒有任何清單時顯示新增卡片與空狀態說明', (tester) async {
      await pumpApp(tester, library(playlists: const []));

      expect(find.byType(NewPlaylistCard), findsOneWidget);
      expect(find.byType(PlaylistCard), findsNothing);
      expect(find.text(l10n.playlists_empty), findsOneWidget);
    });
  });

  group('卡片內容', () {
    testWidgets('顯示項目數與前兩首曲名;曲庫已沒有的曲目不算', (tester) async {
      await pumpApp(tester, library());

      // Road trip 存了 4 個 trackId,其中 `gone` 不在曲庫。
      final roadTrip = card(tester, 'Road trip');
      expect(roadTrip.count, 3);
      expect(roadTrip.previewTitles, ['Charlie', 'Alpha']);
      expect(
        find.descendant(
          of: find.widgetWithText(PlaylistCard, 'Road trip'),
          matching: find.text('3'),
        ),
        findsOneWidget,
      );
    });

    testWidgets('空的清單顯示沒有歌曲的說明,不顯示項目數', (tester) async {
      await pumpApp(tester, library());

      final workout = card(tester, 'Workout');
      expect(workout.count, 0);
      expect(workout.previewTitles, isEmpty);
      expect(
        find.descendant(
          of: find.widgetWithText(PlaylistCard, 'Workout'),
          matching: find.text(l10n.playlist_track_count(0)),
        ),
        findsOneWidget,
      );
    });

    testWidgets('我的最愛顯示清單裡的曲目', (tester) async {
      await pumpApp(tester, library());

      final favorites = card(tester, l10n.playlist_favorites);
      expect(favorites.count, 1);
      expect(favorites.previewTitles, ['Charlie']);
    });

    testWidgets('最近播放依播放時間由新到舊預覽', (tester) async {
      await pumpApp(tester, library());

      final recent = card(tester, l10n.playlist_recently_played);
      expect(recent.count, 2);
      expect(recent.previewTitles, ['Bravo', 'Alpha']);
    });

    testWidgets('書籤清單沒有書籤時不顯示沒有歌曲的說明', (tester) async {
      await pumpApp(tester, library());

      final bookmarks = card(tester, l10n.output_bookmarks);
      expect(bookmarks.count, 0);
      expect(bookmarks.emptyLabel, isNull);
    });

    // 系統清單不能改名 / 刪除:卡片不接長按,長按後放開等同點擊。
    testWidgets('使用者清單可長按開操作表單,系統清單不接長按', (tester) async {
      await pumpApp(tester, library());

      expect(card(tester, 'Road trip').onLongPress, isNotNull);
      expect(card(tester, l10n.playlist_favorites).onLongPress, isNull);
      expect(card(tester, l10n.playlist_recently_played).onLongPress, isNull);
      expect(card(tester, l10n.playlist_with_lyrics).onLongPress, isNull);
      expect(card(tester, l10n.output_bookmarks).onLongPress, isNull);
    });
  });

  testWidgets('點卡片進入該清單的詳細頁', (tester) async {
    await pumpApp(tester, library());

    await tapAndSettle(tester, find.text('Road trip'));

    final page = tester.widget<PlaylistDetailPage>(
      find.byType(PlaylistDetailPage),
    );
    expect(page.playlistId, roadTripId);
    expect(page.openAddTracksOnOpen, isFalse);
  });
}
