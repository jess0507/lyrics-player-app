import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:seek_player/features/playlists/playlist_add_tracks_page.dart';
import 'package:seek_player/features/playlists/playlist_detail_page.dart';
import 'package:seek_player/features/playlists/widgets/new_playlist_card.dart';
import 'package:seek_player/features/playlists/widgets/playlist_card.dart';
import 'package:seek_player/features/playlists/widgets/playlist_name_dialog.dart';
import 'package:seek_player/shared/widgets/dialog_action_button.dart';

import '../../helpers/fixtures.dart';
import '../../helpers/test_app.dart';

/// 「媒體庫 › 播放清單」區塊的操作:新增、重新命名、刪除。
void main() {
  TestAppData library() => TestAppData(
    tracks: sampleTracks,
    fileStats: sampleFileStats,
    playStats: samplePlayStats,
    playlists: samplePlaylists(),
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

  /// 對話框裡文字為 [label] 的按鈕。
  Finder dialogButton(String label) =>
      find.widgetWithText(DialogActionButton, label);

  /// 在命名對話框輸入 [name]。
  Future<void> enterName(WidgetTester tester, String name) async {
    await tester.enterText(find.byType(TextField), name);
    await tester.pump();
  }

  group('新增', () {
    testWidgets('點新增卡片開命名對話框;名稱留空時確認鈕停用', (tester) async {
      await pumpApp(tester, library());

      await tapAndSettle(tester, find.byType(NewPlaylistCard));

      expect(find.byType(PlaylistNameDialog), findsOneWidget);
      expect(inDialog(find.text(l10n.playlist_new)), findsOneWidget);
      DialogActionButton confirm() => tester.widget<DialogActionButton>(
        dialogButton(l10n.common_confirm),
      );
      expect(confirm().onPressed, isNull);

      // 只有空白也算留空。
      await enterName(tester, '   ');
      expect(confirm().onPressed, isNull);

      await enterName(tester, 'Chill');
      expect(confirm().onPressed, isNotNull);
    });

    testWidgets('輸入名稱確認:建立清單,進入它的詳細頁並直接開增加項目頁', (tester) async {
      final app = await pumpApp(tester, library());
      final before = app.playlists.all.length;

      await tapAndSettle(tester, find.byType(NewPlaylistCard));
      await enterName(tester, '  Chill  ');
      await tapAndSettle(tester, dialogButton(l10n.common_confirm));

      // 名稱去掉前後空白;新清單是空的。
      expect(app.playlists.all, hasLength(before + 1));
      final created = app.playlists.all.singleWhere((p) => p.name == 'Chill');
      expect(created.trackIds, isEmpty);

      expect(find.byType(PlaylistAddTracksPage), findsOneWidget);
      final addTracks = tester.widget<PlaylistAddTracksPage>(
        find.byType(PlaylistAddTracksPage),
      );
      expect(addTracks.playlistId, created.id);
      expect(addTracks.reorderable, isFalse);
      // 詳細頁在增加項目頁底下。
      final detail = tester.widget<PlaylistDetailPage>(
        find.byType(PlaylistDetailPage, skipOffstage: false),
      );
      expect(detail.playlistId, created.id);
      expect(detail.openAddTracksOnOpen, isTrue);
    });

    testWidgets('按取消:不建立清單', (tester) async {
      final app = await pumpApp(tester, library());
      final before = app.playlists.all.length;

      await tapAndSettle(tester, find.byType(NewPlaylistCard));
      await enterName(tester, 'Chill');
      await tapAndSettle(tester, dialogButton(l10n.common_cancel));

      expect(find.byType(PlaylistNameDialog), findsNothing);
      expect(app.playlists.all, hasLength(before));
      expect(find.byType(PlaylistDetailPage), findsNothing);
    });
  });

  group('長按', () {
    testWidgets('長按使用者清單:表單標題是清單名稱,選項為重新命名與刪除', (tester) async {
      await pumpApp(tester, library());

      await longPressAndSettle(tester, find.text('Road trip'));

      expect(find.byType(BottomSheet), findsOneWidget);
      expect(inSheet(find.text('Road trip')), findsOneWidget);
      expect(inSheet(find.text(l10n.playlist_rename)), findsOneWidget);
      expect(inSheet(find.text(l10n.playlist_delete)), findsOneWidget);
    });

    testWidgets('長按系統清單不開重新命名 / 刪除的表單', (tester) async {
      await pumpApp(tester, library());

      await longPressAndSettle(tester, find.text(l10n.playlist_favorites));

      expect(find.byType(BottomSheet), findsNothing);
      expect(find.text(l10n.playlist_rename), findsNothing);
      expect(find.text(l10n.playlist_delete), findsNothing);
    });
  });

  group('重新命名', () {
    Future<void> openRenameDialog(WidgetTester tester) async {
      await longPressAndSettle(tester, find.text('Road trip'));
      await tapAndSettle(tester, inSheet(find.text(l10n.playlist_rename)));
    }

    testWidgets('對話框預填目前的名稱', (tester) async {
      await pumpApp(tester, library());

      await openRenameDialog(tester);

      expect(find.byType(BottomSheet), findsNothing);
      expect(inDialog(find.text(l10n.playlist_rename)), findsOneWidget);
      expect(
        tester.widget<TextField>(find.byType(TextField)).controller!.text,
        'Road trip',
      );
    });

    testWidgets('改名確認:卡片顯示新名稱,清單內容與順序不變', (tester) async {
      final app = await pumpApp(tester, library());
      final namesBefore = cardNames(tester);

      await openRenameDialog(tester);
      await enterName(tester, 'Weekend');
      await tapAndSettle(tester, dialogButton(l10n.common_confirm));

      expect(find.byType(PlaylistNameDialog), findsNothing);
      expect(cardNames(tester), [
        for (final name in namesBefore) name == 'Road trip' ? 'Weekend' : name,
      ]);
      final renamed = app.playlists.byId(roadTripId)!;
      expect(renamed.name, 'Weekend');
      expect(renamed.trackIds, ['c', 'gone', 'a', 'b']);
    });

    testWidgets('按取消:名稱不變', (tester) async {
      final app = await pumpApp(tester, library());

      await openRenameDialog(tester);
      await enterName(tester, 'Weekend');
      await tapAndSettle(tester, dialogButton(l10n.common_cancel));

      expect(cardNames(tester), contains('Road trip'));
      expect(cardNames(tester), isNot(contains('Weekend')));
      expect(app.playlists.byId(roadTripId)!.name, 'Road trip');
    });

    testWidgets('名稱清空時確認鈕停用', (tester) async {
      await pumpApp(tester, library());

      await openRenameDialog(tester);
      await enterName(tester, '');

      expect(
        tester
            .widget<DialogActionButton>(dialogButton(l10n.common_confirm))
            .onPressed,
        isNull,
      );
    });
  });

  group('刪除', () {
    Future<void> openDeleteDialog(WidgetTester tester) async {
      await longPressAndSettle(tester, find.text('Road trip'));
      await tapAndSettle(tester, inSheet(find.text(l10n.playlist_delete)));
    }

    testWidgets('先跳確認對話框', (tester) async {
      final app = await pumpApp(tester, library());

      await openDeleteDialog(tester);

      expect(find.byType(BottomSheet), findsNothing);
      expect(inDialog(find.text(l10n.playlist_delete_title)), findsOneWidget);
      expect(inDialog(find.text(l10n.playlist_delete_message)), findsOneWidget);
      // 還沒確認,清單還在。
      expect(app.playlists.byId(roadTripId), isNotNull);
    });

    testWidgets('確認刪除:卡片消失,其他清單不受影響', (tester) async {
      final app = await pumpApp(tester, library());
      final namesBefore = cardNames(tester);

      await openDeleteDialog(tester);
      await tapAndSettle(tester, dialogButton(l10n.common_delete));

      expect(find.byType(AlertDialog), findsNothing);
      expect(cardNames(tester), [
        for (final name in namesBefore)
          if (name != 'Road trip') name,
      ]);
      expect(app.playlists.byId(roadTripId), isNull);
      expect(app.playlists.all, hasLength(namesBefore.length - 1));
    });

    testWidgets('按取消:清單還在', (tester) async {
      final app = await pumpApp(tester, library());

      await openDeleteDialog(tester);
      await tapAndSettle(tester, dialogButton(l10n.common_cancel));

      expect(find.byType(AlertDialog), findsNothing);
      expect(cardNames(tester), contains('Road trip'));
      expect(app.playlists.byId(roadTripId), isNotNull);
    });
  });
}
