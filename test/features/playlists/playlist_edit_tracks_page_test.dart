import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:seek_player/features/playlists/playlist_add_tracks_page.dart';
import 'package:seek_player/features/playlists/widgets/playlist_confirm_button.dart';
import 'package:seek_player/features/playlists/widgets/playlist_edit_tracks_list.dart';
import 'package:seek_player/features/tools/widgets/track_picker_toolbar.dart';
import 'package:seek_player/shared/widgets/dialog_action_button.dart';

import '../../helpers/fixtures.dart';
import '../../helpers/test_app.dart';

/// 播放清單的「編輯播放清單」頁:移除與調整順序都先暫存,按儲存才寫回清單。
void main() {
  TestAppData library() => TestAppData(
    tracks: sampleTracks,
    fileStats: sampleFileStats,
    playStats: samplePlayStats,
    playlists: samplePlaylists(),
  );

  /// Road trip 存的 trackId(`gone` 不在曲庫,畫面上看不到)。
  const savedIds = ['c', 'gone', 'a', 'b'];

  /// 從 Road trip 的詳細頁開更多選單 → 編輯。
  Future<TestApp> openEdit(WidgetTester tester) async {
    final app = await pumpApp(
      tester,
      library(),
      location: '/library/playlists/$roadTripId',
    );
    await tapAndSettle(tester, find.byIcon(Icons.more_vert_rounded));
    await tapAndSettle(tester, inSheet(find.text(l10n.playlist_edit)));
    return app;
  }

  PlaylistConfirmButton saveButton(WidgetTester tester) =>
      tester.widget<PlaylistConfirmButton>(find.byType(PlaylistConfirmButton));

  PlaylistEditTracksList list(WidgetTester tester) => tester
      .widget<PlaylistEditTracksList>(find.byType(PlaylistEditTracksList));

  /// 點 [trackId] 那一列左側的移除鈕。
  Future<void> remove(WidgetTester tester, String trackId) => tapAndSettle(
    tester,
    find.descendant(
      of: find.byKey(ValueKey(trackId)),
      matching: find.byIcon(Icons.remove_circle_outline),
    ),
  );

  /// 模擬把清單拖曳成 [trackIds] 的順序。
  /// 直接呼叫清單回報新順序的 callback,不模擬拖曳手勢本身。
  Future<void> reorder(WidgetTester tester, List<String> trackIds) async {
    list(tester).onReorder(trackIds);
    await tester.pumpAndSettle();
  }

  Future<void> save(WidgetTester tester) =>
      tapAndSettle(tester, find.byType(PlaylistConfirmButton));

  group('顯示', () {
    testWidgets('標題為編輯播放清單,依清單順序列出已加入的曲目', (tester) async {
      await openEdit(tester);

      expect(
        find.widgetWithText(AppBar, l10n.playlist_edit_tracks),
        findsOneWidget,
      );
      expect(trackTitles(tester), ['Charlie', 'Alpha', 'Bravo']);
      expect(list(tester).reorderable, isTrue);
    });

    testWidgets('沒有變更時儲存鈕停用', (tester) async {
      await openEdit(tester);

      expect(saveButton(tester).label, l10n.common_save);
      expect(saveButton(tester).onPressed, isNull);
    });
  });

  group('移除', () {
    testWidgets('點移除鈕:該列消失、儲存鈕啟用,但清單還沒變', (tester) async {
      final app = await openEdit(tester);

      await remove(tester, 'a');

      expect(trackTitles(tester), ['Charlie', 'Bravo']);
      expect(saveButton(tester).onPressed, isNotNull);
      expect(app.playlists.byId(roadTripId)!.trackIds, savedIds);
    });

    testWidgets('儲存:寫回清單並回到詳細頁;畫面上看不到的曲目保留', (tester) async {
      final app = await openEdit(tester);

      await remove(tester, 'a');
      await save(tester);

      expect(find.byType(PlaylistAddTracksPage), findsNothing);
      expect(app.playlists.byId(roadTripId)!.trackIds, ['c', 'gone', 'b']);
      expect(trackTitles(tester), ['Charlie', 'Bravo']);
    });

    testWidgets('直接返回:放棄變更', (tester) async {
      final app = await openEdit(tester);

      await remove(tester, 'a');
      await tapAndSettle(tester, find.byType(BackButton));

      expect(find.byType(PlaylistAddTracksPage), findsNothing);
      expect(app.playlists.byId(roadTripId)!.trackIds, savedIds);
      expect(trackTitles(tester), ['Charlie', 'Alpha', 'Bravo']);
    });

    testWidgets('全部移除:確認後清單變空,儲存後只剩畫面上看不到的曲目', (tester) async {
      final app = await openEdit(tester);

      await tapAndSettle(
        tester,
        iconButtonWithTooltip(l10n.playlist_remove_all),
      );
      expect(
        inDialog(find.text(l10n.playlist_remove_all_confirm)),
        findsOneWidget,
      );
      await tapAndSettle(
        tester,
        find.widgetWithText(DialogActionButton, l10n.common_confirm),
      );

      expect(trackTitles(tester), isEmpty);
      expect(find.text(l10n.playlist_empty), findsOneWidget);

      await save(tester);
      expect(app.playlists.byId(roadTripId)!.trackIds, ['gone']);
    });

    testWidgets('全部移除時按取消:曲目還在', (tester) async {
      await openEdit(tester);

      await tapAndSettle(
        tester,
        iconButtonWithTooltip(l10n.playlist_remove_all),
      );
      await tapAndSettle(
        tester,
        find.widgetWithText(DialogActionButton, l10n.common_cancel),
      );

      expect(trackTitles(tester), ['Charlie', 'Alpha', 'Bravo']);
      expect(saveButton(tester).onPressed, isNull);
    });
  });

  group('調整順序', () {
    testWidgets('調整後畫面照新順序,儲存後寫回清單', (tester) async {
      final app = await openEdit(tester);

      await reorder(tester, ['a', 'c', 'b']);

      expect(trackTitles(tester), ['Alpha', 'Charlie', 'Bravo']);
      expect(saveButton(tester).onPressed, isNotNull);
      expect(app.playlists.byId(roadTripId)!.trackIds, savedIds);

      await save(tester);

      // 畫面上看不到的曲目排到最後。
      expect(app.playlists.byId(roadTripId)!.trackIds, ['a', 'c', 'b', 'gone']);
      expect(trackTitles(tester), ['Alpha', 'Charlie', 'Bravo']);
    });

    testWidgets('調整順序後再移除,儲存結果兩者都套用', (tester) async {
      final app = await openEdit(tester);

      await reorder(tester, ['b', 'a', 'c']);
      await remove(tester, 'a');
      await save(tester);

      expect(app.playlists.byId(roadTripId)!.trackIds, ['b', 'c', 'gone']);
    });

    testWidgets('搜尋中不能拖曳排序', (tester) async {
      await openEdit(tester);

      await tapAndSettle(
        tester,
        find.descendant(
          of: find.byType(TrackPickerToolbar),
          matching: iconButtonWithTooltip(l10n.music_search),
        ),
      );
      await enterTextAndSettle(tester, 'a');

      expect(list(tester).reorderable, isFalse);
    });
  });
}
