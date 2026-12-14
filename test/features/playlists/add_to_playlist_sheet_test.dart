import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:seek_player/shared/widgets/dialog_action_button.dart';
import 'package:seek_player/shared/widgets/sheet_action_tile.dart';

import '../../helpers/fixtures.dart';
import '../../helpers/test_app.dart';

/// 「加入播放清單」表單:把一首歌加進清單、再點一次移除、新增清單並加入。
void main() {
  TestAppData library() => TestAppData(
    tracks: sampleTracks,
    fileStats: sampleFileStats,
    playStats: samplePlayStats,
    playlists: samplePlaylists(),
  );

  /// 從歌曲區塊長按 [title] → 加入播放清單,開啟表單。
  Future<void> openSheetFor(WidgetTester tester, String title) async {
    await longPressAndSettle(tester, find.text(title));
    await tapAndSettle(tester, find.text(l10n.playlist_add_to));
  }

  /// 表單裡名稱為 [name] 的那一列。
  Finder row(String name) => inSheet(find.widgetWithText(SheetActionTile, name));

  /// 表單裡各列的名稱,由上到下。
  List<String> rowLabels(WidgetTester tester) => [
    for (final tile in tester.widgetList<SheetActionTile>(
      inSheet(find.byType(SheetActionTile)),
    ))
      tile.label,
  ];

  group('顯示', () {
    testWidgets('列出新增播放清單、我的最愛與使用者清單;不列最近播放 / 有歌詞 / 書籤', (
      tester,
    ) async {
      await pumpApp(tester, library());

      await openSheetFor(tester, 'Delta');

      // 我的最愛在前,使用者清單依建立時間由舊到新。
      expect(rowLabels(tester), [
        l10n.playlist_new,
        l10n.playlist_favorites,
        'Road trip',
        'Workout',
      ]);
    });

    testWidgets('已包含這首歌的清單列尾打勾,其他沒有', (tester) async {
      await pumpApp(tester, library());

      // Alpha 在 Road trip 裡,不在我的最愛與 Workout。
      await openSheetFor(tester, 'Alpha');

      Finder check(String name) => find.descendant(
        of: row(name),
        matching: find.byIcon(Icons.check_rounded),
      );
      expect(check('Road trip'), findsOneWidget);
      expect(check('Workout'), findsNothing);
      expect(check(l10n.playlist_favorites), findsNothing);
    });
  });

  group('加入 / 移除', () {
    testWidgets('點清單:把歌加到清單最後、表單收起並跳提示', (tester) async {
      final app = await pumpApp(tester, library());

      await openSheetFor(tester, 'Echo');
      await tapAndSettle(tester, row('Road trip'));

      expect(find.byType(BottomSheet), findsNothing);
      expect(app.playlists.byId(roadTripId)!.trackIds, [
        'c',
        'gone',
        'a',
        'b',
        'e',
      ]);
      // 其他清單不受影響。
      expect(app.playlists.byId(workoutId)!.trackIds, isEmpty);
      await expectToast(tester, l10n.playlist_added('Road trip'));
    });

    testWidgets('加到空的清單', (tester) async {
      final app = await pumpApp(tester, library());

      await openSheetFor(tester, 'Alpha');
      await tapAndSettle(tester, row('Workout'));

      expect(app.playlists.byId(workoutId)!.trackIds, ['a']);
      await expectToast(tester, l10n.playlist_added('Workout'));
    });

    testWidgets('點我的最愛:加入我的最愛,提示用在地化的清單名稱', (tester) async {
      final app = await pumpApp(tester, library());

      await openSheetFor(tester, 'Alpha');
      await tapAndSettle(tester, row(l10n.playlist_favorites));

      expect(app.playlists.byId(favoritesId)!.trackIds, ['c', 'a']);
      await expectToast(tester, l10n.playlist_added(l10n.playlist_favorites));
    });

    testWidgets('點已包含這首歌的清單:從清單移除並跳提示', (tester) async {
      final app = await pumpApp(tester, library());

      await openSheetFor(tester, 'Alpha');
      await tapAndSettle(tester, row('Road trip'));

      expect(find.byType(BottomSheet), findsNothing);
      expect(app.playlists.byId(roadTripId)!.trackIds, ['c', 'gone', 'b']);
      await expectToast(tester, l10n.playlist_removed('Road trip'));
    });

    testWidgets('加入後再開表單,該清單已打勾', (tester) async {
      await pumpApp(tester, library());

      await openSheetFor(tester, 'Alpha');
      await tapAndSettle(tester, row('Workout'));
      await expectToast(tester, l10n.playlist_added('Workout'));

      await openSheetFor(tester, 'Alpha');

      expect(
        find.descendant(
          of: row('Workout'),
          matching: find.byIcon(Icons.check_rounded),
        ),
        findsOneWidget,
      );
    });
  });

  group('新增播放清單', () {
    testWidgets('輸入名稱確認:建立清單並把歌加進去', (tester) async {
      final app = await pumpApp(tester, library());
      final before = app.playlists.all.length;

      await openSheetFor(tester, 'Alpha');
      await tapAndSettle(tester, row(l10n.playlist_new));
      await tester.enterText(find.byType(TextField), 'Chill');
      await tester.pump();
      await tapAndSettle(
        tester,
        find.widgetWithText(DialogActionButton, l10n.common_confirm),
      );

      expect(find.byType(AlertDialog), findsNothing);
      expect(find.byType(BottomSheet), findsNothing);
      expect(app.playlists.all, hasLength(before + 1));
      final created = app.playlists.all.singleWhere((p) => p.name == 'Chill');
      expect(created.trackIds, ['a']);
      await expectToast(tester, l10n.playlist_added('Chill'));
    });

    testWidgets('命名時按取消:不建立清單、也不加入', (tester) async {
      final app = await pumpApp(tester, library());
      final before = app.playlists.all.length;

      await openSheetFor(tester, 'Echo');
      await tapAndSettle(tester, row(l10n.playlist_new));
      await tester.enterText(find.byType(TextField), 'Chill');
      await tester.pump();
      await tapAndSettle(
        tester,
        find.widgetWithText(DialogActionButton, l10n.common_cancel),
      );

      expect(find.byType(AlertDialog), findsNothing);
      expect(app.playlists.all, hasLength(before));
      expect(
        app.playlists.all.where((p) => p.trackIds.contains('e')),
        isEmpty,
      );
    });
  });
}
