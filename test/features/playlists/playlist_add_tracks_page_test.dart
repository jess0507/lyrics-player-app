import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:seek_player/features/music_list/models/track.dart';
import 'package:seek_player/features/playlists/models/playlist_entity.dart';
import 'package:seek_player/features/playlists/playlist_add_tracks_page.dart';
import 'package:seek_player/features/playlists/widgets/playlist_add_tracks_tile.dart';
import 'package:seek_player/features/playlists/widgets/playlist_confirm_button.dart';
import 'package:seek_player/features/playlists/widgets/playlist_select_all_tile.dart';
import 'package:seek_player/features/tools/widgets/track_picker_toolbar.dart';

import '../../helpers/fixtures.dart';
import '../../helpers/test_app.dart';

/// 播放清單的「增加項目」頁:勾選尚未加入的曲目,按確認才一次寫回清單。
void main() {
  TestAppData library({List<Track>? tracks, List<PlaylistEntity>? playlists}) =>
      TestAppData(
        tracks: tracks ?? sampleTracks,
        fileStats: sampleFileStats,
        playStats: samplePlayStats,
        playlists: playlists ?? samplePlaylists(),
      );

  /// 從 Road trip 的詳細頁點「新增歌曲」列進來。
  /// Road trip 已有 Charlie、Alpha、Bravo,尚未加入的是 Echo、Delta。
  Future<TestApp> openAddTracks(WidgetTester tester, TestAppData data) async {
    final app = await pumpApp(
      tester,
      data,
      location: '/library/playlists/$roadTripId',
    );
    await tapAndSettle(tester, find.byType(PlaylistAddTracksTile));
    return app;
  }

  PlaylistConfirmButton confirmButton(WidgetTester tester) =>
      tester.widget<PlaylistConfirmButton>(find.byType(PlaylistConfirmButton));

  bool allSelected(WidgetTester tester) => tester
      .widget<PlaylistSelectAllTile>(find.byType(PlaylistSelectAllTile))
      .allSelected;

  /// 開啟頁內搜尋並輸入 [query]。
  Future<void> search(WidgetTester tester, String query) async {
    await tapAndSettle(
      tester,
      find.descendant(
        of: find.byType(TrackPickerToolbar),
        matching: iconButtonWithTooltip(l10n.music_search),
      ),
    );
    await enterTextAndSettle(tester, query);
  }

  group('顯示', () {
    testWidgets('標題為新增歌曲,只列尚未加入的曲目(加入時間新到舊)', (tester) async {
      await openAddTracks(tester, library());

      expect(
        find.widgetWithText(AppBar, l10n.playlist_add_tracks),
        findsOneWidget,
      );
      expect(trackTitles(tester), ['Echo', 'Delta']);
    });

    testWidgets('還沒勾選時確認鈕停用', (tester) async {
      await openAddTracks(tester, library());

      expect(confirmButton(tester).label, l10n.playlist_add_tracks);
      expect(confirmButton(tester).onPressed, isNull);
      expect(allSelected(tester), isFalse);
    });

    testWidgets('曲庫的歌都已加入時顯示說明', (tester) async {
      await openAddTracks(
        tester,
        library(
          playlists: [
            playlist(
              roadTripId,
              'Road trip',
              trackIds: ['a', 'b', 'c', 'd', 'e'],
            ),
          ],
        ),
      );

      expect(find.text(l10n.playlist_all_added), findsOneWidget);
      expect(find.byType(PlaylistConfirmButton), findsNothing);
    });

    testWidgets('曲庫為空時顯示沒有音樂的說明', (tester) async {
      await openAddTracks(tester, library(tracks: const []));

      expect(find.text(l10n.music_empty), findsOneWidget);
      expect(find.byType(PlaylistConfirmButton), findsNothing);
    });
  });

  group('勾選', () {
    testWidgets('點曲目勾選,確認鈕顯示數量;再點一次取消', (tester) async {
      await openAddTracks(tester, library());

      await tapAndSettle(tester, find.text('Echo'));
      expect(confirmButton(tester).label, l10n.playlist_add_tracks_count(1));
      expect(confirmButton(tester).onPressed, isNotNull);

      await tapAndSettle(tester, find.text('Delta'));
      expect(confirmButton(tester).label, l10n.playlist_add_tracks_count(2));
      expect(allSelected(tester), isTrue);

      await tapAndSettle(tester, find.text('Echo'));
      expect(confirmButton(tester).label, l10n.playlist_add_tracks_count(1));
      expect(allSelected(tester), isFalse);
    });

    testWidgets('全選 / 取消全選', (tester) async {
      await openAddTracks(tester, library());

      await tapAndSettle(tester, find.byType(PlaylistSelectAllTile));
      expect(allSelected(tester), isTrue);
      expect(confirmButton(tester).label, l10n.playlist_add_tracks_count(2));

      await tapAndSettle(tester, find.byType(PlaylistSelectAllTile));
      expect(allSelected(tester), isFalse);
      expect(confirmButton(tester).onPressed, isNull);
    });

    testWidgets('勾選只是暫存,按確認前清單不變', (tester) async {
      final app = await openAddTracks(tester, library());

      await tapAndSettle(tester, find.byType(PlaylistSelectAllTile));

      expect(app.playlists.byId(roadTripId)!.trackIds, ['c', 'gone', 'a', 'b']);
    });
  });

  group('確認 / 放棄', () {
    testWidgets('按確認:依勾選順序加到清單最後,並回到詳細頁', (tester) async {
      final app = await openAddTracks(tester, library());

      await tapAndSettle(tester, find.text('Delta'));
      await tapAndSettle(tester, find.text('Echo'));
      await tapAndSettle(tester, find.byType(PlaylistConfirmButton));

      expect(find.byType(PlaylistAddTracksPage), findsNothing);
      expect(app.playlists.byId(roadTripId)!.trackIds, [
        'c',
        'gone',
        'a',
        'b',
        'd',
        'e',
      ]);
      expect(trackTitles(tester), [
        'Charlie',
        'Alpha',
        'Bravo',
        'Delta',
        'Echo',
      ]);
    });

    testWidgets('直接返回:放棄勾選,清單不變', (tester) async {
      final app = await openAddTracks(tester, library());

      await tapAndSettle(tester, find.byType(PlaylistSelectAllTile));
      await tapAndSettle(tester, find.byType(BackButton));

      expect(find.byType(PlaylistAddTracksPage), findsNothing);
      expect(app.playlists.byId(roadTripId)!.trackIds, ['c', 'gone', 'a', 'b']);
      expect(trackTitles(tester), ['Charlie', 'Alpha', 'Bravo']);
    });

    testWidgets('加完再進來,剛加入的曲目不再列出', (tester) async {
      await openAddTracks(tester, library());

      await tapAndSettle(tester, find.text('Echo'));
      await tapAndSettle(tester, find.byType(PlaylistConfirmButton));
      await tapAndSettle(tester, find.byType(PlaylistAddTracksTile));

      expect(trackTitles(tester), ['Delta']);
    });
  });

  group('搜尋', () {
    testWidgets('輸入關鍵字只列出符合的曲目', (tester) async {
      await openAddTracks(tester, library());

      await search(tester, 'ech');

      expect(trackTitles(tester), ['Echo']);
    });

    testWidgets('沒有符合的曲目時顯示找不到', (tester) async {
      await openAddTracks(tester, library());

      await search(tester, 'zzz');

      expect(trackTitles(tester), isEmpty);
      expect(find.text(l10n.playlist_search_no_result), findsOneWidget);
      expect(find.byType(PlaylistSelectAllTile), findsNothing);
    });

    testWidgets('搜尋中全選只勾選列出的曲目', (tester) async {
      final app = await openAddTracks(tester, library());

      await search(tester, 'ech');
      await tapAndSettle(tester, find.byType(PlaylistSelectAllTile));
      expect(confirmButton(tester).label, l10n.playlist_add_tracks_count(1));

      await tapAndSettle(tester, find.byType(PlaylistConfirmButton));
      expect(app.playlists.byId(roadTripId)!.trackIds.last, 'e');
      expect(app.playlists.byId(roadTripId)!.trackIds, isNot(contains('d')));
    });

    testWidgets('搜尋中按返回只關閉搜尋,已勾選的保留', (tester) async {
      await openAddTracks(tester, library());

      await tapAndSettle(tester, find.text('Echo'));
      await search(tester, 'del');
      await tapAndSettle(tester, find.byType(BackButton));

      expect(find.byType(PlaylistAddTracksPage), findsOneWidget);
      expect(find.byType(TextField), findsNothing);
      expect(trackTitles(tester), ['Echo', 'Delta']);
      expect(confirmButton(tester).label, l10n.playlist_add_tracks_count(1));
    });
  });
}
