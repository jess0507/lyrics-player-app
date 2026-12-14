import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:seek_player/features/bookmarks/models/bookmark_entity.dart';
import 'package:seek_player/features/bookmarks/output_bookmarks_page.dart';
import 'package:seek_player/features/playlists/models/playlist_entity.dart';
import 'package:seek_player/features/playlists/widgets/playlist_card.dart';
import 'package:seek_player/shared/format.dart';
import 'package:seek_player/shared/widgets/sheet_action_tile.dart';
import 'package:seek_player/shared/widgets/track_list_tile.dart';

import '../../helpers/fixtures.dart';
import '../../helpers/test_app.dart';

/// 「書籤」播放清單的內容頁:書籤的顯示、空狀態與長按刪除。
/// (點書籤會開播放頁,留到播放器那一批再測。)
void main() {
  /// 新到舊:Alpha 0:10(3/3)、Charlie 0:05(3/2)、Alpha 1:05「Chorus」(3/1);
  /// `gone` 不在曲庫,不顯示。
  List<BookmarkEntity> sampleBookmarks() => [
    bookmark(
      1,
      'a',
      seconds: 65,
      createdAt: DateTime(2026, 3, 1),
      note: 'Chorus',
    ),
    bookmark(2, 'c', seconds: 5, createdAt: DateTime(2026, 3, 2)),
    bookmark(3, 'gone', seconds: 30, createdAt: DateTime(2026, 3, 4)),
    bookmark(4, 'a', seconds: 10, createdAt: DateTime(2026, 3, 3)),
  ];

  TestAppData library({
    List<BookmarkEntity> bookmarks = const [],
    Map<String, Object> prefs = const {},
  }) => TestAppData(
    tracks: sampleTracks,
    fileStats: sampleFileStats,
    playStats: samplePlayStats,
    playlists: samplePlaylists(),
    bookmarks: bookmarks,
    prefs: prefs,
  );

  final location = '/library/playlists/${SystemPlaylistIds.bookmarks}';

  String time(int seconds) => formatDuration(Duration(seconds: seconds));

  /// 書籤 [id] 那一列。
  Finder row(int id) => find.byKey(ValueKey(id));

  group('顯示', () {
    testWidgets('書籤清單的詳細頁就是書籤頁,頂欄為書籤', (tester) async {
      await pumpApp(
        tester,
        library(bookmarks: sampleBookmarks()),
        location: location,
      );

      expect(find.byType(OutputBookmarksPage), findsOneWidget);
      expect(
        find.widgetWithText(AppBar, l10n.output_bookmarks),
        findsOneWidget,
      );
    });

    testWidgets('依加入時間由新到舊,同一首歌的多個書籤各佔一列;曲庫已沒有的不顯示', (tester) async {
      await pumpApp(
        tester,
        library(bookmarks: sampleBookmarks()),
        location: location,
      );

      expect(trackTitles(tester), ['Alpha', 'Charlie', 'Alpha']);
    });

    testWidgets('每列右側顯示書籤時間點,有註記的再顯示註記', (tester) async {
      await pumpApp(
        tester,
        library(bookmarks: sampleBookmarks()),
        location: location,
      );

      Finder inRow(int id, String text) =>
          find.descendant(of: row(id), matching: find.text(text));
      expect(inRow(1, time(65)), findsOneWidget);
      expect(inRow(1, 'Chorus'), findsOneWidget);
      expect(inRow(2, time(5)), findsOneWidget);
      expect(inRow(4, time(10)), findsOneWidget);
      // 只有書籤 1 有註記。
      expect(find.text('Chorus'), findsOneWidget);
    });

    testWidgets('沒有書籤時顯示空狀態說明', (tester) async {
      await pumpApp(tester, library(), location: location);

      expect(find.byType(TrackListTile), findsNothing);
      expect(find.text(l10n.output_bookmarks_empty), findsOneWidget);
    });
  });

  group('長按', () {
    testWidgets('表單標題是曲名,副標題是時間點與註記,選項為刪除書籤', (tester) async {
      await pumpApp(
        tester,
        library(bookmarks: sampleBookmarks()),
        location: location,
      );

      await longPressAndSettle(tester, row(1));

      expect(inSheet(find.text('Alpha')), findsOneWidget);
      expect(inSheet(find.text('${time(65)} · Chorus')), findsOneWidget);
      final tile = tester.widget<SheetActionTile>(
        inSheet(find.byType(SheetActionTile)),
      );
      expect(tile.label, l10n.bookmark_delete);
    });

    testWidgets('沒有註記的書籤,副標題只有時間點', (tester) async {
      await pumpApp(
        tester,
        library(bookmarks: sampleBookmarks()),
        location: location,
      );

      await longPressAndSettle(tester, row(2));

      expect(inSheet(find.text(time(5))), findsOneWidget);
    });

    testWidgets('點刪除書籤:該列消失,同一首歌的其他書籤還在', (tester) async {
      final app = await pumpApp(
        tester,
        library(bookmarks: sampleBookmarks()),
        location: location,
      );

      await longPressAndSettle(tester, row(1));
      await tapAndSettle(tester, find.text(l10n.bookmark_delete));

      expect(find.byType(BottomSheet), findsNothing);
      expect(row(1), findsNothing);
      expect(trackTitles(tester), ['Alpha', 'Charlie']);
      expect([for (final b in app.bookmarks.all) b.id], [2, 3, 4]);
    });

    testWidgets('刪到沒有書籤時顯示空狀態', (tester) async {
      await pumpApp(
        tester,
        library(
          bookmarks: [bookmark(1, 'a', seconds: 65, createdAt: DateTime(2026))],
        ),
        location: location,
      );

      await longPressAndSettle(tester, row(1));
      await tapAndSettle(tester, find.text(l10n.bookmark_delete));

      expect(find.text(l10n.output_bookmarks_empty), findsOneWidget);
    });
  });

  testWidgets('播放清單列表的書籤卡片顯示書籤數與曲名', (tester) async {
    await pumpApp(
      tester,
      library(
        bookmarks: sampleBookmarks(),
        prefs: const {librarySectionPrefKey: librarySectionPlaylists},
      ),
    );

    final card = tester.widget<PlaylistCard>(
      find.widgetWithText(PlaylistCard, l10n.output_bookmarks),
    );
    // 數的是書籤個數(同一首歌兩個書籤算兩個)。
    expect(card.count, 3);
    expect(card.previewTitles, ['Alpha', 'Charlie']);
  });
}
