import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:seek_player/core/analytics/analytics_events.dart';
import 'package:seek_player/core/analytics/analytics_reporter.dart';
import 'package:seek_player/features/player/services/open_tool_editor.dart';
import 'package:seek_player/features/player/widgets/lyrics_menu_action.dart';
import 'package:seek_player/features/tools/models/tool_kind.dart';
import 'package:seek_player/l10n/app_localizations.dart';
import 'package:seek_player/shared/widgets/sheet_action_tile.dart';

/// 次控制列歌詞按鈕在歌詞頁再點一次、且該曲已有歌詞時顯示的 bottom sheet:
/// 選擇「編輯歌詞」(歌詞文字編輯頁)或「製作歌詞」(工具 › 製作歌詞的該曲編輯頁)。
/// 後續頁面以呼叫端的 [context] / [ref] 開啟,生命週期不隨本表單結束。
void showLyricsEntrySheet(
  BuildContext context,
  WidgetRef ref, {
  required String trackId,
  required String title,
}) {
  showModalBottomSheet<void>(
    context: context,
    // 開在 root navigator:從螢幕最下面升起,蓋住底部導覽列與 mini player。
    useRootNavigator: true,
    showDragHandle: true,
    builder: (sheetContext) {
      final l10n = AppLocalizations.of(sheetContext)!;
      return SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SheetActionTile(
              icon: LyricsMenuAction.edit.icon,
              label: LyricsMenuAction.edit.label(l10n),
              onTap: () {
                Navigator.of(sheetContext).pop();
                // 分析事件由 runLyricsMenuAction 記錄。
                runLyricsMenuAction(
                  context,
                  ref,
                  LyricsMenuAction.edit,
                  trackId: trackId,
                  title: title,
                );
              },
            ),
            SheetActionTile(
              icon: ToolKind.lyrics.icon,
              label: l10n.tools_lyrics,
              onTap: () {
                Navigator.of(sheetContext).pop();
                logAnalyticsAction(
                  PlayerAction.lyricsButton,
                  option: ToolKind.lyrics,
                );
                openToolEditorFromPlayer(
                  context,
                  tool: ToolKind.lyrics,
                  trackId: trackId,
                );
              },
            ),
            // 底部留白比照排序表單。
            const SizedBox(height: 16),
          ],
        ),
      );
    },
  );
}
