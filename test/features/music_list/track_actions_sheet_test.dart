import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:seek_player/shared/format.dart';
import 'package:seek_player/shared/widgets/sheet_action_tile.dart';

import '../../helpers/fixtures.dart';
import '../../helpers/test_app.dart';

/// 長按歌曲開的操作表單:顯示哪些選項,以及各選項點下去的結果。
void main() {
  TestAppData library() => TestAppData(
    tracks: sampleTracks,
    fileStats: sampleFileStats,
    playStats: samplePlayStats,
    playlists: samplePlaylists(),
  );

  /// 曲目資訊對話框裡內容為 [value] 的欄位(可選取文字)。
  Finder infoValue(String value) =>
      find.byWidgetPredicate((w) => w is SelectableText && w.data == value);

  group('長按顯示的選項', () {
    testWidgets('表單標題是曲名,選項為加入我的最愛 / 加入播放清單 / 曲目資訊', (tester) async {
      await pumpApp(tester, library());

      await longPressAndSettle(tester, find.text('Alpha'));

      expect(find.byType(BottomSheet), findsOneWidget);
      expect(inSheet(find.text('Alpha')), findsOneWidget);
      expect(inSheet(find.byType(SheetActionTile)), findsNWidgets(3));
      expect(
        inSheet(find.text(l10n.playlist_add_to_favorites)),
        findsOneWidget,
      );
      expect(inSheet(find.text(l10n.playlist_add_to)), findsOneWidget);
      expect(inSheet(find.text(l10n.music_track_info)), findsOneWidget);
      // 歌曲區塊不是播放清單,沒有「從清單移除」。
      expect(find.text(l10n.playlist_remove_track), findsNothing);
    });

    testWidgets('已在我的最愛的曲目,第一個選項改為從我的最愛移除', (tester) async {
      await pumpApp(tester, library());

      // Charlie 在我的最愛裡。
      await longPressAndSettle(tester, find.text('Charlie'));

      expect(
        inSheet(find.text(l10n.playlist_remove_from_favorites)),
        findsOneWidget,
      );
      expect(find.text(l10n.playlist_add_to_favorites), findsNothing);
    });

    testWidgets('長按不會開始播放', (tester) async {
      final app = await pumpApp(tester, library());

      await longPressAndSettle(tester, find.text('Alpha'));

      expect(app.playback.requests, isEmpty);
    });
  });

  group('我的最愛', () {
    testWidgets('點加入我的最愛:表單收起、寫入清單並跳提示', (tester) async {
      final app = await pumpApp(tester, library());

      await longPressAndSettle(tester, find.text('Alpha'));
      await tapAndSettle(tester, find.text(l10n.playlist_add_to_favorites));

      expect(find.byType(BottomSheet), findsNothing);
      expect(app.playlists.byId(favoritesId)!.trackIds, ['c', 'a']);
      await expectToast(tester, l10n.playlist_added(l10n.playlist_favorites));
    });

    testWidgets('點從我的最愛移除:表單收起、從清單移除並跳提示', (tester) async {
      final app = await pumpApp(tester, library());

      await longPressAndSettle(tester, find.text('Charlie'));
      await tapAndSettle(
        tester,
        find.text(l10n.playlist_remove_from_favorites),
      );

      expect(find.byType(BottomSheet), findsNothing);
      expect(app.playlists.byId(favoritesId)!.trackIds, isEmpty);
      await expectToast(tester, l10n.playlist_removed(l10n.playlist_favorites));
    });
  });

  group('曲目資訊', () {
    testWidgets('顯示曲名、歌手、時長與檔案位置', (tester) async {
      await pumpApp(tester, library());

      await longPressAndSettle(tester, find.text('Alpha'));
      await tapAndSettle(tester, find.text(l10n.music_track_info));

      expect(find.byType(BottomSheet), findsNothing);
      expect(inDialog(find.text('Alpha')), findsOneWidget);
      expect(inDialog(find.text(l10n.track_info_artist)), findsOneWidget);
      expect(infoValue('Zed'), findsOneWidget);
      expect(inDialog(find.text(l10n.track_info_duration)), findsOneWidget);
      expect(infoValue(formatDuration(trackAlpha.duration!)), findsOneWidget);
      expect(inDialog(find.text(l10n.track_info_location)), findsOneWidget);
      expect(infoValue(trackAlpha.filePath), findsOneWidget);
    });

    testWidgets('沒有歌手 / 時長時顯示未知', (tester) async {
      await pumpApp(tester, library());

      // Delta 沒有歌手也沒有時長。
      await longPressAndSettle(tester, find.text('Delta'));
      await tapAndSettle(tester, find.text(l10n.music_track_info));

      expect(infoValue(l10n.common_unknown), findsNWidgets(2));
    });

    testWidgets('點確定關閉對話框', (tester) async {
      await pumpApp(tester, library());

      await longPressAndSettle(tester, find.text('Alpha'));
      await tapAndSettle(tester, find.text(l10n.music_track_info));
      await tapAndSettle(tester, inDialog(find.text(l10n.common_ok)));

      expect(find.byType(AlertDialog), findsNothing);
    });
  });

  testWidgets('點加入播放清單:換成選擇播放清單的表單', (tester) async {
    await pumpApp(tester, library());

    await longPressAndSettle(tester, find.text('Alpha'));
    await tapAndSettle(tester, find.text(l10n.playlist_add_to));

    // 原本的操作表單收起,新的表單列出「新增播放清單」與各清單。
    expect(find.byType(BottomSheet), findsOneWidget);
    expect(find.text(l10n.music_track_info), findsNothing);
    expect(inSheet(find.text(l10n.playlist_new)), findsOneWidget);
    expect(inSheet(find.text('Road trip')), findsOneWidget);
  });
}
