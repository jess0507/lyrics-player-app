import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:seek_player/features/library/library_page.dart';
import 'package:seek_player/features/library/widgets/library_sort_button.dart';
import 'package:seek_player/features/playlists/models/playlist_entity.dart';
import 'package:seek_player/features/playlists/playlist_add_tracks_page.dart';
import 'package:seek_player/features/playlists/playlist_detail_page.dart';
import 'package:seek_player/features/playlists/widgets/playlist_add_tracks_tile.dart';
import 'package:seek_player/features/tools/models/track_sort.dart';
import 'package:seek_player/features/tools/widgets/track_sort_option_tile.dart';
import 'package:seek_player/shared/widgets/dialog_action_button.dart';
import 'package:seek_player/shared/widgets/sheet_action_tile.dart';
import 'package:seek_player/shared/widgets/track_list_tile.dart';

import '../../helpers/fixtures.dart';
import '../../helpers/test_app.dart';

/// 使用者播放清單的詳細頁:曲目顯示、點擊播放、長按移除、更多選單與排序。
/// (系統清單的詳細頁另見 playlist_detail_system_test.dart。)
void main() {
  TestAppData library({List<PlaylistEntity>? playlists}) => TestAppData(
    tracks: sampleTracks,
    fileStats: sampleFileStats,
    playStats: samplePlayStats,
    playlists: playlists ?? samplePlaylists(),
  );

  String detail(int id) => '/library/playlists/$id';

  /// Road trip 依清單順序顯示的曲名(`gone` 不在曲庫,略過)。
  const roadTripTitles = ['Charlie', 'Alpha', 'Bravo'];

  Future<void> openMoreMenu(WidgetTester tester) =>
      tapAndSettle(tester, find.byIcon(Icons.more_vert_rounded));

  /// 表單裡各選項的文字,由上到下。
  List<String> sheetLabels(WidgetTester tester) => [
    for (final tile in tester.widgetList<SheetActionTile>(
      inSheet(find.byType(SheetActionTile)),
    ))
      tile.label,
  ];

  group('顯示', () {
    testWidgets('頂欄是清單名稱,曲目依清單順序顯示;曲庫已沒有的曲目略過', (tester) async {
      await pumpApp(tester, library(), location: detail(roadTripId));

      expect(find.widgetWithText(AppBar, 'Road trip'), findsOneWidget);
      expect(trackTitles(tester), roadTripTitles);
    });

    testWidgets('最後一首下方有新增歌曲列', (tester) async {
      await pumpApp(tester, library(), location: detail(roadTripId));

      expect(find.byType(PlaylistAddTracksTile), findsOneWidget);
      expect(
        tester.getTopLeft(find.byType(PlaylistAddTracksTile)).dy,
        greaterThan(tester.getTopLeft(find.byType(TrackListTile).last).dy),
      );
    });

    testWidgets('空的清單只顯示新增歌曲列', (tester) async {
      await pumpApp(tester, library(), location: detail(workoutId));

      expect(find.widgetWithText(AppBar, 'Workout'), findsOneWidget);
      expect(find.byType(TrackListTile), findsNothing);
      expect(find.byType(PlaylistAddTracksTile), findsOneWidget);
    });

    testWidgets('點新增歌曲列開增加項目頁', (tester) async {
      await pumpApp(tester, library(), location: detail(roadTripId));

      await tapAndSettle(tester, find.byType(PlaylistAddTracksTile));

      final page = tester.widget<PlaylistAddTracksPage>(
        find.byType(PlaylistAddTracksPage),
      );
      expect(page.playlistId, roadTripId);
      expect(page.reorderable, isFalse);
    });
  });

  group('播放', () {
    testWidgets('點曲目:以清單曲目為佇列播放,並記下清單的最近播放時間', (tester) async {
      final app = await pumpApp(
        tester,
        library(),
        location: detail(roadTripId),
      );
      expect(app.playlists.byId(roadTripId)!.lastPlayedAt, isNull);

      await tapAndSettle(tester, find.text('Alpha'));

      final request = app.playback.requests.single;
      expect(request.titles, roadTripTitles);
      expect(request.index, 1);
      expect(app.playlists.byId(roadTripId)!.lastPlayedAt, isNotNull);
      // 只記這個清單。
      expect(app.playlists.byId(workoutId)!.lastPlayedAt, isNull);
    });
  });

  group('長按曲目', () {
    testWidgets('選項為我的最愛 / 從清單移除 / 加入播放清單 / 曲目資訊', (tester) async {
      await pumpApp(tester, library(), location: detail(roadTripId));

      await longPressAndSettle(tester, find.text('Alpha'));

      expect(inSheet(find.text('Alpha')), findsOneWidget);
      expect(sheetLabels(tester), [
        l10n.playlist_add_to_favorites,
        l10n.playlist_remove_track,
        l10n.playlist_add_to,
        l10n.music_track_info,
      ]);
    });

    testWidgets('點從清單移除:該列消失,其他曲目順序不變', (tester) async {
      final app = await pumpApp(
        tester,
        library(),
        location: detail(roadTripId),
      );

      await longPressAndSettle(tester, find.text('Alpha'));
      await tapAndSettle(tester, find.text(l10n.playlist_remove_track));

      expect(find.byType(BottomSheet), findsNothing);
      expect(trackTitles(tester), ['Charlie', 'Bravo']);
      expect(app.playlists.byId(roadTripId)!.trackIds, ['c', 'gone', 'b']);
    });

    testWidgets('移除最後一首後只剩新增歌曲列', (tester) async {
      await pumpApp(
        tester,
        library(
          playlists: [
            favoritesPlaylist(),
            playlist(roadTripId, 'Road trip', trackIds: ['a']),
          ],
        ),
        location: detail(roadTripId),
      );

      await longPressAndSettle(tester, find.text('Alpha'));
      await tapAndSettle(tester, find.text(l10n.playlist_remove_track));

      expect(find.byType(TrackListTile), findsNothing);
      expect(find.byType(PlaylistAddTracksTile), findsOneWidget);
    });
  });

  group('更多選單', () {
    testWidgets('有曲目的清單:新增歌曲 / 編輯 / 刪除播放清單', (tester) async {
      await pumpApp(tester, library(), location: detail(roadTripId));

      await openMoreMenu(tester);

      expect(inSheet(find.text('Road trip')), findsOneWidget);
      expect(sheetLabels(tester), [
        l10n.playlist_add_tracks,
        l10n.playlist_edit,
        l10n.playlist_delete,
      ]);
    });

    testWidgets('空的清單沒有編輯', (tester) async {
      await pumpApp(tester, library(), location: detail(workoutId));

      await openMoreMenu(tester);

      expect(sheetLabels(tester), [
        l10n.playlist_add_tracks,
        l10n.playlist_delete,
      ]);
    });

    testWidgets('點編輯開可拖曳排序的編輯頁', (tester) async {
      await pumpApp(tester, library(), location: detail(roadTripId));

      await openMoreMenu(tester);
      await tapAndSettle(tester, inSheet(find.text(l10n.playlist_edit)));

      final page = tester.widget<PlaylistAddTracksPage>(
        find.byType(PlaylistAddTracksPage),
      );
      expect(page.playlistId, roadTripId);
      expect(page.reorderable, isTrue);
    });

    testWidgets('刪除播放清單:確認後回到媒體庫,清單已刪除', (tester) async {
      final app = await pumpApp(
        tester,
        library(),
        location: detail(roadTripId),
      );

      await openMoreMenu(tester);
      await tapAndSettle(tester, inSheet(find.text(l10n.playlist_delete)));
      expect(inDialog(find.text(l10n.playlist_delete_title)), findsOneWidget);
      await tapAndSettle(
        tester,
        find.widgetWithText(DialogActionButton, l10n.common_delete),
      );

      expect(find.byType(PlaylistDetailPage), findsNothing);
      expect(find.byType(LibraryPage), findsOneWidget);
      expect(app.playlists.byId(roadTripId), isNull);
    });

    testWidgets('刪除時按取消:留在詳細頁,清單還在', (tester) async {
      final app = await pumpApp(
        tester,
        library(),
        location: detail(roadTripId),
      );

      await openMoreMenu(tester);
      await tapAndSettle(tester, inSheet(find.text(l10n.playlist_delete)));
      await tapAndSettle(
        tester,
        find.widgetWithText(DialogActionButton, l10n.common_cancel),
      );

      expect(find.byType(PlaylistDetailPage), findsOneWidget);
      expect(app.playlists.byId(roadTripId), isNotNull);
      expect(trackTitles(tester), roadTripTitles);
    });
  });

  group('排序', () {
    Finder option(TrackSortField field) =>
        find.widgetWithText(TrackSortOptionTile, field.label(l10n));

    Future<void> openSortSheet(WidgetTester tester) =>
        tapAndSettle(tester, find.byType(LibrarySortButton));

    testWidgets('面板比歌曲區塊多一個清單順序,預設選中它', (tester) async {
      await pumpApp(tester, library(), location: detail(roadTripId));

      await openSortSheet(tester);

      for (final field in TrackSortField.forPlaylist) {
        expect(option(field), findsOneWidget, reason: field.name);
      }
      expect(
        tester
            .widget<TrackSortOptionTile>(option(TrackSortField.custom))
            .selected,
        isTrue,
      );
    });

    testWidgets('選名稱:曲目改依 A 到 Z 排列,並記在清單上', (tester) async {
      final app = await pumpApp(
        tester,
        library(),
        location: detail(roadTripId),
      );

      await openSortSheet(tester);
      await tapAndSettle(tester, option(TrackSortField.name));

      expect(trackTitles(tester), ['Alpha', 'Bravo', 'Charlie']);
      final saved = app.playlists.byId(roadTripId)!;
      expect(saved.sortField, TrackSortField.name.name);
      expect(saved.sortDescending, isFalse);
      // 排序只影響顯示,不改清單存的順序。
      expect(saved.trackIds, ['c', 'gone', 'a', 'b']);
    });

    testWidgets('排序後點曲目,播放佇列是排序後的順序', (tester) async {
      final app = await pumpApp(
        tester,
        library(),
        location: detail(roadTripId),
      );

      await openSortSheet(tester);
      await tapAndSettle(tester, option(TrackSortField.name));
      await tapAndSettle(tester, find.text('Bravo'));

      final request = app.playback.requests.single;
      expect(request.titles, ['Alpha', 'Bravo', 'Charlie']);
      expect(request.index, 1);
    });

    testWidgets('選回清單順序:恢復清單存的順序', (tester) async {
      await pumpApp(
        tester,
        library(
          playlists: [
            playlist(
              roadTripId,
              'Road trip',
              trackIds: ['c', 'a', 'b'],
              sortField: TrackSortField.name.name,
              sortDescending: false,
            ),
          ],
        ),
        location: detail(roadTripId),
      );
      expect(trackTitles(tester), ['Alpha', 'Bravo', 'Charlie']);

      await openSortSheet(tester);
      await tapAndSettle(tester, option(TrackSortField.custom));

      expect(trackTitles(tester), roadTripTitles);
    });

    testWidgets('清單記了排序時,進頁就照紀錄排', (tester) async {
      await pumpApp(
        tester,
        library(
          playlists: [
            playlist(
              roadTripId,
              'Road trip',
              trackIds: ['a', 'b', 'c'],
              sortField: TrackSortField.duration.name,
              sortDescending: true,
            ),
          ],
        ),
        location: detail(roadTripId),
      );

      // 時長由長到短:Charlie 300s、Alpha 200s、Bravo 100s。
      expect(trackTitles(tester), ['Charlie', 'Alpha', 'Bravo']);
    });
  });
}
