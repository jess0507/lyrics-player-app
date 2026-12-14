import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:seek_player/features/library/library_page.dart';
import 'package:seek_player/features/library/models/library_section.dart';
import 'package:seek_player/features/library/providers/library_section_controller.dart';
import 'package:seek_player/features/music_list/models/track.dart';
import 'package:seek_player/shared/widgets/playing_indicator.dart';
import 'package:seek_player/shared/widgets/rescan_button.dart';
import 'package:seek_player/shared/widgets/track_list_tile.dart';

import '../../helpers/fixtures.dart';
import '../../helpers/test_app.dart';

/// 「媒體庫 › 歌曲」區塊:曲目的顯示、空狀態、載入中、點擊播放與播放中的標示。
void main() {
  TestAppData library({String? currentTrackId}) => TestAppData(
    tracks: sampleTracks,
    fileStats: sampleFileStats,
    playStats: samplePlayStats,
    playlists: samplePlaylists(),
    currentTrackId: currentTrackId,
  );

  /// 曲目列 [trackId] 裡的 [text]。
  Finder inTile(String trackId, String text) => find.descendant(
    of: find.byKey(ValueKey(trackId)),
    matching: find.text(text),
  );

  group('顯示', () {
    testWidgets('每首顯示標題與歌手,沒有歌手的只顯示標題', (tester) async {
      await pumpApp(tester, library());

      expect(find.byType(TrackListTile), findsNWidgets(sampleTracks.length));
      expect(inTile('a', 'Alpha'), findsOneWidget);
      expect(inTile('a', 'Zed'), findsOneWidget);
      // Bravo 沒有歌手:整列只有標題一段文字。
      expect(inTile('b', 'Bravo'), findsOneWidget);
      expect(
        find.descendant(
          of: find.byKey(const ValueKey('b')),
          matching: find.byType(Text),
        ),
        findsOneWidget,
      );
    });

    testWidgets('預設依加入時間由新到舊排列', (tester) async {
      await pumpApp(tester, library());

      expect(trackTitles(tester), titlesByTimeAddedDesc);
    });

    testWidgets('載入中顯示轉圈,不顯示空狀態', (tester) async {
      final pending = Completer<List<Track>>();
      await pumpApp(
        tester,
        TestAppData(libraryLoading: pending.future),
        settle: false,
      );

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      expect(find.text(l10n.music_empty), findsNothing);
      expect(find.byType(RescanButton), findsNothing);
    });
  });

  group('空狀態', () {
    testWidgets('曲庫為空時顯示說明與重新掃描按鈕,並自動重新掃描一次', (tester) async {
      final app = await pumpApp(tester, const TestAppData());

      expect(find.text(l10n.music_empty), findsOneWidget);
      expect(find.byType(RescanButton), findsOneWidget);
      expect(find.byType(TrackListTile), findsNothing);
      expect(app.library.refreshCount, 1);
    });

    testWidgets('點重新掃描後列出掃到的曲目', (tester) async {
      final app = await pumpApp(tester, const TestAppData());
      app.library.rescanResult = [trackAlpha, trackBravo];

      await tapAndSettle(tester, find.byType(RescanButton));

      expect(app.library.refreshCount, 2);
      expect(trackTitles(tester), unorderedEquals(['Alpha', 'Bravo']));
      expect(find.text(l10n.music_empty), findsNothing);
    });

    testWidgets('未授權時先跳出權限說明;選擇暫不允許就不掃描', (tester) async {
      final app = await pumpApp(
        tester,
        const TestAppData(audioPermissionGranted: false),
      );

      expect(inDialog(find.text(l10n.permission_title)), findsOneWidget);

      await tapAndSettle(tester, find.text(l10n.permission_deny));

      expect(find.byType(AlertDialog), findsNothing);
      expect(app.library.refreshCount, 0);
      expect(find.text(l10n.music_empty), findsOneWidget);
    });
  });

  group('播放', () {
    testWidgets('點曲目:以畫面上的順序為佇列,從點的那一首開始播放', (tester) async {
      final app = await pumpApp(tester, library());

      await tapAndSettle(tester, find.text('Bravo'));

      expect(app.playback.requests, hasLength(1));
      final request = app.playback.requests.single;
      expect(request.titles, titlesByTimeAddedDesc);
      expect(request.index, titlesByTimeAddedDesc.indexOf('Bravo'));
      expect(request.track.trackId, 'b');
    });

    testWidgets('播放中的曲目以主題色標題與播放指示器標示,其他列沒有', (tester) async {
      await pumpApp(tester, library(currentTrackId: 'c'));

      final primary = Theme.of(
        tester.element(find.byType(LibraryPage)),
      ).colorScheme.primary;
      Color? titleColor(String trackId, String title) =>
          tester.widget<Text>(inTile(trackId, title)).style?.color;

      expect(titleColor('c', 'Charlie'), primary);
      expect(titleColor('a', 'Alpha'), isNot(primary));
      expect(find.byType(PlayingIndicator), findsOneWidget);
      expect(
        find.descendant(
          of: find.byKey(const ValueKey('c')),
          matching: find.byType(PlayingIndicator),
        ),
        findsOneWidget,
      );
    });

    testWidgets('沒有在播放時,沒有任何一列顯示播放指示器', (tester) async {
      await pumpApp(tester, library());

      expect(find.byType(PlayingIndicator), findsNothing);
    });
  });

  testWidgets('從別的區塊切回歌曲時靜默重新掃描', (tester) async {
    final app = await pumpApp(tester, library());
    final section = app.container.read(librarySectionProvider.notifier);
    expect(app.library.refreshIfGrantedCount, 0);

    section.select(LibrarySection.playlists);
    await tester.pumpAndSettle();
    expect(app.library.refreshIfGrantedCount, 0);

    section.select(LibrarySection.localMusic);
    await tester.pumpAndSettle();
    expect(app.library.refreshIfGrantedCount, 1);
  });
}
