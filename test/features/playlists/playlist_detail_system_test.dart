import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/intl.dart';

import 'package:seek_player/features/library/widgets/library_sort_button.dart';
import 'package:seek_player/features/lyrics/models/lyrics_entity.dart';
import 'package:seek_player/features/playlists/models/playlist_entity.dart';
import 'package:seek_player/features/playlists/widgets/playlist_add_tracks_tile.dart';
import 'package:seek_player/shared/widgets/dialog_action_button.dart';
import 'package:seek_player/shared/widgets/sheet_action_tile.dart';
import 'package:seek_player/shared/widgets/track_list_tile.dart';

import '../../helpers/fixtures.dart';
import '../../helpers/test_app.dart';

/// 系統播放清單(我的最愛 / 最近播放 / 有歌詞)的詳細頁:與使用者清單不同的地方。
/// 書籤清單另見 bookmarks/output_bookmarks_page_test.dart。
void main() {
  TestAppData library({
    List<PlaylistEntity>? playlists,
    List<LyricsEntity> lyrics = const [],
  }) => TestAppData(
    tracks: sampleTracks,
    fileStats: sampleFileStats,
    playStats: samplePlayStats,
    playlists: playlists ?? samplePlaylists(),
    lyrics: lyrics,
  );

  String detail(int id) => '/library/playlists/$id';

  List<String> sheetLabels(WidgetTester tester) => [
    for (final tile in tester.widgetList<SheetActionTile>(
      inSheet(find.byType(SheetActionTile)),
    ))
      tile.label,
  ];

  Future<void> openMoreMenu(WidgetTester tester) =>
      tapAndSettle(tester, find.byIcon(Icons.more_vert_rounded));

  group('我的最愛', () {
    testWidgets('頂欄顯示在地化名稱,列出清單裡的曲目,可新增歌曲', (tester) async {
      await pumpApp(tester, library(), location: detail(favoritesId));

      expect(
        find.widgetWithText(AppBar, l10n.playlist_favorites),
        findsOneWidget,
      );
      expect(trackTitles(tester), ['Charlie']);
      expect(find.byType(PlaylistAddTracksTile), findsOneWidget);
    });

    testWidgets('長按曲目:沒有加入 / 移出我的最愛那一列,用從清單移除', (tester) async {
      final app = await pumpApp(
        tester,
        library(),
        location: detail(favoritesId),
      );

      await longPressAndSettle(tester, find.text('Charlie'));

      expect(sheetLabels(tester), [
        l10n.playlist_remove_track,
        l10n.playlist_add_to,
        l10n.music_track_info,
      ]);

      await tapAndSettle(tester, find.text(l10n.playlist_remove_track));
      expect(find.byType(TrackListTile), findsNothing);
      expect(app.playlists.byId(favoritesId)!.trackIds, isEmpty);
    });

    testWidgets('更多選單可新增歌曲與編輯,不能刪除', (tester) async {
      await pumpApp(tester, library(), location: detail(favoritesId));

      await openMoreMenu(tester);

      expect(sheetLabels(tester), [
        l10n.playlist_add_tracks,
        l10n.playlist_edit,
      ]);
    });
  });

  group('最近播放', () {
    testWidgets('依播放時間由新到舊,並依日期分組', (tester) async {
      await pumpApp(tester, library(), location: detail(recentlyPlayedId));

      expect(
        find.widgetWithText(AppBar, l10n.playlist_recently_played),
        findsOneWidget,
      );
      expect(trackTitles(tester), ['Bravo', 'Alpha']);
      final format = DateFormat.yMMMd(testLocale.toString());
      expect(find.text(format.format(DateTime(2026, 3, 3))), findsOneWidget);
      expect(find.text(format.format(DateTime(2026, 3, 1))), findsOneWidget);
    });

    testWidgets('今天與昨天播放的以「今天 / 昨天」為標題', (tester) async {
      final now = DateTime.now();
      await pumpApp(
        tester,
        library(
          playlists: [
            favoritesPlaylist(),
            recentlyPlayedPlaylist(
              played: {
                'a': DateTime(now.year, now.month, now.day, 0, 0, 2),
                'b': DateTime(now.year, now.month, now.day, 0, 0, 1),
                'c': DateTime(now.year, now.month, now.day - 1, 12),
              },
            ),
          ],
        ),
        location: detail(recentlyPlayedId),
      );

      expect(trackTitles(tester), ['Alpha', 'Bravo', 'Charlie']);
      // 同一天的曲目共用一個標題。
      expect(find.text(l10n.common_today), findsOneWidget);
      expect(find.text(l10n.common_yesterday), findsOneWidget);
    });

    testWidgets('沒有排序按鈕,也不能新增歌曲', (tester) async {
      await pumpApp(tester, library(), location: detail(recentlyPlayedId));

      expect(find.byType(LibrarySortButton), findsNothing);
      expect(find.byType(PlaylistAddTracksTile), findsNothing);
    });

    testWidgets('點曲目:以播放紀錄為佇列播放', (tester) async {
      final app = await pumpApp(
        tester,
        library(),
        location: detail(recentlyPlayedId),
      );

      await tapAndSettle(tester, find.text('Alpha'));

      final request = app.playback.requests.single;
      expect(request.titles, ['Bravo', 'Alpha']);
      expect(request.index, 1);
      expect(app.playlists.byId(recentlyPlayedId)!.lastPlayedAt, isNotNull);
    });

    testWidgets('長按曲目:沒有從清單移除', (tester) async {
      await pumpApp(tester, library(), location: detail(recentlyPlayedId));

      await longPressAndSettle(tester, find.text('Alpha'));

      expect(sheetLabels(tester), [
        l10n.playlist_add_to_favorites,
        l10n.playlist_add_to,
        l10n.music_track_info,
      ]);
    });

    testWidgets('更多選單只有清空;確認後清單變空', (tester) async {
      final app = await pumpApp(
        tester,
        library(),
        location: detail(recentlyPlayedId),
      );

      await openMoreMenu(tester);
      expect(sheetLabels(tester), [l10n.playlist_clear_recently_played]);

      await tapAndSettle(
        tester,
        inSheet(find.text(l10n.playlist_clear_recently_played)),
      );
      expect(
        inDialog(find.text(l10n.playlist_clear_recently_played_confirm)),
        findsOneWidget,
      );
      await tapAndSettle(
        tester,
        find.widgetWithText(DialogActionButton, l10n.common_confirm),
      );

      expect(app.playlists.byId(recentlyPlayedId)!.recentlyPlayed, isEmpty);
      expect(find.byType(TrackListTile), findsNothing);
      expect(find.text(l10n.playlist_empty), findsOneWidget);
    });

    testWidgets('清空時按取消:紀錄還在', (tester) async {
      final app = await pumpApp(
        tester,
        library(),
        location: detail(recentlyPlayedId),
      );

      await openMoreMenu(tester);
      await tapAndSettle(
        tester,
        inSheet(find.text(l10n.playlist_clear_recently_played)),
      );
      await tapAndSettle(
        tester,
        find.widgetWithText(DialogActionButton, l10n.common_cancel),
      );

      expect(
        app.playlists.byId(recentlyPlayedId)!.recentlyPlayed,
        hasLength(2),
      );
      expect(trackTitles(tester), ['Bravo', 'Alpha']);
    });

    testWidgets('沒有紀錄時顯示空狀態,清空選項停用', (tester) async {
      await pumpApp(
        tester,
        library(playlists: [favoritesPlaylist(), recentlyPlayedPlaylist()]),
        location: detail(recentlyPlayedId),
      );

      expect(find.text(l10n.playlist_empty), findsOneWidget);

      await openMoreMenu(tester);
      final clear = tester.widget<SheetActionTile>(
        inSheet(find.byType(SheetActionTile)),
      );
      expect(clear.label, l10n.playlist_clear_recently_played);
      expect(clear.onTap, isNull);
    });
  });

  group('有歌詞', () {
    /// Alpha(3/1 加入歌詞)、Charlie(3/2)有歌詞;`gone` 不在曲庫。
    List<LyricsEntity> sampleLyrics() => [
      lyrics('a', addedAt: DateTime(2026, 3, 1)),
      lyrics('c', addedAt: DateTime(2026, 3, 2)),
      lyrics('gone', addedAt: DateTime(2026, 3, 3)),
    ];

    final withLyricsId = SystemPlaylistIds.withLyrics;

    testWidgets('列出曲庫中有歌詞的曲目,依歌詞加入時間由新到舊', (tester) async {
      await pumpApp(
        tester,
        library(lyrics: sampleLyrics()),
        location: detail(withLyricsId),
      );

      expect(
        find.widgetWithText(AppBar, l10n.playlist_with_lyrics),
        findsOneWidget,
      );
      expect(trackTitles(tester), ['Charlie', 'Alpha']);
    });

    testWidgets('可以排序,但不能新增歌曲,也沒有更多選單', (tester) async {
      await pumpApp(
        tester,
        library(lyrics: sampleLyrics()),
        location: detail(withLyricsId),
      );

      expect(find.byType(LibrarySortButton), findsOneWidget);
      expect(find.byType(PlaylistAddTracksTile), findsNothing);
      expect(find.byIcon(Icons.more_vert_rounded), findsNothing);
    });

    testWidgets('長按曲目:沒有從清單移除', (tester) async {
      await pumpApp(
        tester,
        library(lyrics: sampleLyrics()),
        location: detail(withLyricsId),
      );

      await longPressAndSettle(tester, find.text('Alpha'));

      expect(sheetLabels(tester), [
        l10n.playlist_add_to_favorites,
        l10n.playlist_add_to,
        l10n.music_track_info,
      ]);
    });

    testWidgets('沒有任何歌詞時顯示空狀態', (tester) async {
      await pumpApp(tester, library(), location: detail(withLyricsId));

      expect(find.byType(TrackListTile), findsNothing);
      expect(find.text(l10n.playlist_empty), findsOneWidget);
    });
  });
}
