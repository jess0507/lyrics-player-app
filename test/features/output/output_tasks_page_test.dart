import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:seek_player/shared/widgets/sheet_action_tile.dart';
import 'package:seek_player/shared/widgets/track_list_tile.dart';

import '../../helpers/fixtures.dart';
import '../../helpers/test_app.dart';

/// 「工具 › 任務」:進行中的歌詞任務(AI 產生 / 對時)。
/// (點任務會開播放頁,留到播放器那一批再測。)
void main() {
  /// Alpha 產生中、Bravo 對時中;`gone` 不在曲庫,不顯示。
  String sampleJobs() => jsonEncode({
    'a': {'jobId': 'job-a', 'mode': 'generate', 'title': 'Alpha'},
    'gone': {'jobId': 'job-x', 'mode': 'generate', 'title': 'Gone'},
    'b': {'jobId': 'job-b', 'mode': 'align', 'title': 'Bravo'},
  });

  TestAppData library({String? jobs}) => TestAppData(
    tracks: sampleTracks,
    fileStats: sampleFileStats,
    playStats: samplePlayStats,
    playlists: samplePlaylists(),
    prefs: {pendingLyricsJobsPrefKey: ?jobs},
  );

  const location = '/tools/output/tasks';

  Finder inRow(String trackId, String text) => find.descendant(
    of: find.byKey(ValueKey(trackId)),
    matching: find.text(text),
  );

  testWidgets('沒有進行中的任務時顯示空狀態', (tester) async {
    await pumpApp(tester, library(), location: location);

    expect(find.widgetWithText(AppBar, l10n.output_tasks), findsOneWidget);
    expect(find.text(l10n.output_tasks_empty), findsOneWidget);
    expect(find.byType(TrackListTile), findsNothing);
  });

  testWidgets('依送出順序列出任務的曲目,對不到曲庫的略過', (tester) async {
    await pumpApp(tester, library(jobs: sampleJobs()), location: location);

    expect(trackTitles(tester), ['Alpha', 'Bravo']);
    expect(find.text(l10n.output_tasks_empty), findsNothing);
  });

  testWidgets('每列右側標示任務種類:產生 / 對時', (tester) async {
    await pumpApp(tester, library(jobs: sampleJobs()), location: location);

    expect(inRow('a', l10n.output_task_generate), findsOneWidget);
    expect(inRow('b', l10n.output_task_align), findsOneWidget);
  });

  testWidgets('舊版紀錄沒有 jobId 也能顯示', (tester) async {
    await pumpApp(
      tester,
      library(
        jobs: jsonEncode({
          'c': {'mode': 'align', 'title': 'Charlie'},
        }),
      ),
      location: location,
    );

    expect(trackTitles(tester), ['Charlie']);
    expect(inRow('c', l10n.output_task_align), findsOneWidget);
  });

  testWidgets('長按開曲目操作表單,沒有從清單移除', (tester) async {
    await pumpApp(tester, library(jobs: sampleJobs()), location: location);

    await longPressAndSettle(tester, find.text('Alpha'));

    expect(inSheet(find.text('Alpha')), findsOneWidget);
    expect(
      [
        for (final tile in tester.widgetList<SheetActionTile>(
          inSheet(find.byType(SheetActionTile)),
        ))
          tile.label,
      ],
      [
        l10n.playlist_add_to_favorites,
        l10n.playlist_add_to,
        l10n.music_track_info,
      ],
    );
  });
}
