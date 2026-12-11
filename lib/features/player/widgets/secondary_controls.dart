import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:seek_player/core/analytics/analytics_events.dart';
import 'package:seek_player/core/analytics/analytics_reporter.dart';
import 'package:seek_player/core/audio/audio_player_service.dart';
import 'package:seek_player/features/lyrics/providers/track_has_lyrics_provider.dart';
import 'package:seek_player/features/player/services/open_tool_editor.dart';
import 'package:seek_player/l10n/app_localizations.dart';
import 'package:seek_player/features/player/widgets/lyrics_entry_sheet.dart';
import 'package:seek_player/features/player/widgets/play_mode_button.dart';
import 'package:seek_player/features/player/widgets/share_track_button.dart';
import 'package:seek_player/features/tools/models/tool_kind.dart';

/// 次控制列圖示的固定大小。
const _kIconSize = 24.0;

/// 左右兩個圖示按鈕的佔位寬度;固定寬度讓中間的歌詞按鈕保持置中。
const _kSideSlot = 48.0;

/// 次控制列:左側分享、中間歌詞文字按鈕(先切到歌詞頁;已在歌詞頁時再點,
/// 無歌詞進製作歌詞頁、有歌詞開選單選編輯 / 製作歌詞)、右側播放模式。
/// 其餘動作收進曲名列的「更多」選單([PlayerTrackHeader])。
class SecondaryControls extends ConsumerWidget {
  const SecondaryControls({
    super.key,
    required this.audio,
    required this.enabled,
    this.trackId,
    this.title,
    this.onShowLyricsPage,
  });

  final AudioPlayerService audio;
  final bool enabled;

  /// 目前曲目 id；無曲目時為 null，不顯示自動對時。
  final String? trackId;

  /// 目前曲名，傳給對齊服務。
  final String? title;

  /// 把封面面板切到歌詞頁,由歌詞按鈕呼叫;已經在歌詞頁(沒有切換)時回傳 false。
  final bool Function()? onShowLyricsPage;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lyrics = _buildLyrics(context, ref);
    // 輔助按鈕一律用偏淡的灰,與曲名列的「更多」同色。
    final iconColor = Theme.of(context).colorScheme.outline;
    return Padding(
      // 左右 12:加上 IconButton 自身 12 的內距,圖示對齊 24 的頁緣。
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        children: [
          SizedBox(
            width: _kSideSlot,
            child: ShareTrackButton(
              enabled: enabled,
              trackId: trackId,
              iconSize: _kIconSize,
              color: iconColor,
            ),
          ),
          Expanded(child: Center(child: lyrics)),
          SizedBox(
            width: _kSideSlot,
            child: PlayModeButton(
              audio: audio,
              enabled: enabled,
              iconSize: _kIconSize,
              color: iconColor,
            ),
          ),
        ],
      ),
    );
  }

  /// 歌詞文字按鈕:有曲目時提供。先把封面面板切到歌詞頁;已經在歌詞頁時再點,
  /// 該曲沒有歌詞就進「工具 › 製作歌詞」的該曲編輯頁([LyricsEditorPage]),
  /// 已有歌詞則開 bottom sheet 選「編輯歌詞」或「製作歌詞」
  /// ([showLyricsEntrySheet])。
  Widget? _buildLyrics(BuildContext context, WidgetRef ref) {
    final id = trackId;
    if (id == null) return null;
    final l10n = AppLocalizations.of(context)!;
    final hasLyrics = ref.watch(trackHasLyricsProvider(id));
    final showPage = onShowLyricsPage;
    final theme = Theme.of(context);
    return TextButton(
      style: TextButton.styleFrom(
        foregroundColor: theme.colorScheme.outline,
        textStyle: theme.textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.w500,
        ),
      ),
      onPressed: !enabled
          ? null
          : () {
              if (showPage != null && showPage()) {
                // 切到內嵌歌詞頁:不帶 option。
                logAnalyticsAction(PlayerAction.lyricsButton);
                return;
              }
              if (hasLyrics) {
                showLyricsEntrySheet(
                  context,
                  ref,
                  trackId: id,
                  title: title ?? '',
                );
                return;
              }
              // 無歌詞進製作歌詞頁:option 帶工具種類以區分。
              logAnalyticsAction(
                PlayerAction.lyricsButton,
                option: ToolKind.lyrics,
              );
              openToolEditorFromPlayer(
                context,
                tool: ToolKind.lyrics,
                trackId: id,
              );
            },
      child: Text(l10n.settings_player_tab_embedded_lyrics),
    );
  }
}
