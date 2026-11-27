import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:seek_player/core/analytics/analytics_events.dart';
import 'package:seek_player/core/analytics/analytics_reporter.dart';
import 'package:seek_player/core/audio/audio_player_service.dart';
import 'package:seek_player/features/lyrics/providers/track_lyrics_provider.dart';
import 'package:seek_player/features/player/services/open_tool_editor.dart';
import 'package:seek_player/l10n/app_localizations.dart';
import 'package:seek_player/features/player/widgets/lyrics_entry_sheet.dart';
import 'package:seek_player/features/player/widgets/play_mode_button.dart';
import 'package:seek_player/features/player/widgets/secondary_controls_menu.dart';
import 'package:seek_player/features/player/widgets/share_track_button.dart';
import 'package:seek_player/features/tools/models/tool_kind.dart';

/// 次控制列圖示的固定大小。
const _kIconSize = 20.0;

/// 次控制列:播放模式、分享、歌詞(先切到歌詞頁;已在歌詞頁時再點,無歌詞進製作歌詞頁、
/// 有歌詞開選單選編輯 / 製作歌詞),其餘動作(播放速度、
/// 快轉間隔、歌詞字體大小、歌詞對齊方式、加入播放清單、加入書籤、這首歌的書籤、編輯封面)收進「更多」選單。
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
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          PlayModeButton(audio: audio, enabled: enabled, iconSize: _kIconSize),
          ShareTrackButton(
            enabled: enabled,
            trackId: trackId,
            iconSize: _kIconSize,
          ),
          ?lyrics,
          IconButton(
            iconSize: _kIconSize,
            tooltip: MaterialLocalizations.of(context).showMenuTooltip,
            onPressed: enabled
                ? () {
                    logAnalyticsAction(PlayerAction.moreMenuOpen);
                    showSecondaryControlsMenuSheet(
                      context,
                      ref,
                      audio: audio,
                      trackId: trackId,
                      title: title,
                    );
                  }
                : null,
            icon: const Icon(Icons.more_vert),
          ),
        ],
      ),
    );
  }

  /// 歌詞按鈕:有曲目時提供。先把封面面板切到歌詞頁;已經在歌詞頁時再點,
  /// 該曲沒有歌詞就進「工具 › 製作歌詞」的該曲編輯頁([LyricsEditorPage]),
  /// 已有歌詞則開 bottom sheet 選「編輯歌詞」或「製作歌詞」
  /// ([showLyricsEntrySheet])。
  Widget? _buildLyrics(BuildContext context, WidgetRef ref) {
    final id = trackId;
    if (id == null) return null;
    final l10n = AppLocalizations.of(context)!;
    final hasLyrics =
        ref.watch(trackLyricsProvider(id)).valueOrNull?.isNotEmpty ?? false;
    final showPage = onShowLyricsPage;
    return IconButton(
      iconSize: _kIconSize,
      tooltip: l10n.lyrics_show,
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
      icon: const Icon(Icons.lyrics_outlined),
    );
  }
}
