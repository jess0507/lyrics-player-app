import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';

import 'package:seek_player/features/output/output_tasks_page.dart';
import 'package:seek_player/features/output/widgets/output_tasks_row.dart';
import 'package:seek_player/features/tools/models/tool_kind.dart';
import 'package:seek_player/features/tools/tool_track_picker_page.dart';
import 'package:seek_player/features/tools/tools_page.dart';
import 'package:seek_player/shared/widgets/action_row.dart';

import '../../helpers/fixtures.dart';
import '../../helpers/test_app.dart';

/// 「工具」分頁:工具清單、任務列,以及點了之後進哪一頁。
void main() {
  TestAppData library({Map<String, Object> prefs = const {}}) => TestAppData(
    tracks: sampleTracks,
    fileStats: sampleFileStats,
    playStats: samplePlayStats,
    playlists: samplePlaylists(),
    prefs: prefs,
  );

  List<ActionRow> rows(WidgetTester tester) =>
      tester.widgetList<ActionRow>(find.byType(ActionRow)).toList();

  group('顯示', () {
    testWidgets('依序列出各工具的名稱與說明,最後是任務列', (tester) async {
      await pumpApp(tester, library(), location: '/tools');

      expect(
        [for (final row in rows(tester)) row.label],
        [
          for (final tool in ToolKind.values) tool.label(l10n),
          l10n.output_tasks,
        ],
      );
      expect(
        [
          for (final row in rows(tester).take(ToolKind.values.length))
            row.description,
        ],
        [for (final tool in ToolKind.values) tool.description(l10n)],
      );
      // 文字真的畫在畫面上。
      expect(find.text(l10n.tools_lyrics), findsOneWidget);
      expect(find.text(l10n.tools_lyrics_desc), findsOneWidget);
    });

    testWidgets('沒有進行中的任務時,任務列說明目前沒有任務', (tester) async {
      await pumpApp(tester, library(), location: '/tools');

      expect(rows(tester).last.description, l10n.output_tasks_empty);
    });

    testWidgets('有進行中的任務時,任務列顯示曲數(對不到曲庫的不算)', (tester) async {
      await pumpApp(
        tester,
        library(
          prefs: {
            pendingLyricsJobsPrefKey: jsonEncode({
              'a': {'jobId': 'job-a', 'mode': 'generate', 'title': 'Alpha'},
              'b': {'jobId': 'job-b', 'mode': 'align', 'title': 'Bravo'},
              'gone': {'jobId': 'job-x', 'mode': 'align', 'title': 'Gone'},
            }),
          },
        ),
        location: '/tools',
      );

      expect(rows(tester).last.description, l10n.playlist_track_count(2));
    });
  });

  group('導頁', () {
    for (final tool in ToolKind.values) {
      testWidgets('點 ${tool.name} 進該工具的選曲頁', (tester) async {
        final app = await pumpApp(tester, library(), location: '/tools');

        await tapAndSettle(tester, find.text(tool.label(l10n)));

        final page = tester.widget<ToolTrackPickerPage>(
          find.byType(ToolTrackPickerPage),
        );
        expect(page.tool, tool);
        expect(app.location, '/tools/${tool.name}');
      });
    }

    testWidgets('點任務列進任務頁', (tester) async {
      final app = await pumpApp(tester, library(), location: '/tools');

      await tapAndSettle(tester, find.byType(OutputTasksRow));

      expect(find.byType(OutputTasksPage), findsOneWidget);
      expect(app.location, '/tools/output/tasks');
    });

    testWidgets('未知的工具名稱退回工具頁', (tester) async {
      final app = await pumpApp(tester, library(), location: '/tools/bogus');

      expect(find.byType(ToolsPage), findsOneWidget);
      expect(find.byType(ToolTrackPickerPage), findsNothing);
      expect(app.location, '/tools');
    });
  });
}
