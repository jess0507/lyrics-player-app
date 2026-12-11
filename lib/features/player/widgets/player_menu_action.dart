import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:seek_player/core/analytics/analytics_events.dart';
import 'package:seek_player/core/analytics/analytics_reporter.dart';
import 'package:seek_player/core/audio/audio_player_service.dart';
import 'package:seek_player/features/bookmarks/widgets/bookmark_dialog.dart';
import 'package:seek_player/features/bookmarks/widgets/track_bookmarks_dialog.dart';
import 'package:seek_player/features/music_list/models/track.dart';
import 'package:seek_player/features/player/services/open_tool_editor.dart';
import 'package:seek_player/features/player/widgets/lyrics_font_size_sheet.dart';
import 'package:seek_player/features/player/widgets/lyrics_menu_action.dart';
import 'package:seek_player/features/player/widgets/lyrics_text_align_sheet.dart';
import 'package:seek_player/features/player/widgets/seek_step_slider.dart';
import 'package:seek_player/features/player/widgets/share_track_button.dart';
import 'package:seek_player/features/player/widgets/speed_button.dart';
import 'package:seek_player/features/playlists/widgets/add_to_playlist_sheet.dart';
import 'package:seek_player/features/tools/models/tool_kind.dart';
import 'package:seek_player/l10n/app_localizations.dart';
import 'package:seek_player/shared/models/player_default_tab.dart';
import 'package:seek_player/shared/providers/settings_controller.dart';

/// 播放頁「更多」選單([showPlayerMenuSheet])的動作項目,宣告順序即顯示順序。
///
/// 次控制列與歌詞滿版共用同一份清單;[hideLyrics]、[playMode]、[share]
/// 只在歌詞滿版時出現(預設播放頁的次控制列已直接顯示播放模式與分享)。
enum PlayerMenuAction {
  /// 退出滿版歌詞;僅歌詞滿版時顯示。
  hideLyrics,

  /// 切換播放模式;僅歌詞滿版時顯示。點選後選單不關閉,直接更新顯示。
  playMode,

  speed,

  seekStep,

  /// 記下當下播放位置並開啟加入書籤對話框;曲目能在音樂庫對應到時顯示
  /// (書籤頁只列音樂庫內的曲目)。
  bookmark,

  /// 開啟「這首歌的書籤」對話框,列出該曲既有的書籤;顯示條件同 [bookmark]。
  trackBookmarks,

  addToPlaylist,

  /// 分享音樂檔;僅歌詞滿版、且曲目能在音樂庫對應到時顯示。
  share,

  /// 歌詞字體大小;有曲目時顯示(歌詞滿版時需已有歌詞)。
  lyricsFontSize,

  /// 歌詞對齊方式(左 / 中 / 右);顯示條件同 [lyricsFontSize]。
  lyricsTextAlign,

  /// 開啟歌詞文字編輯頁([LyricsEditPage]);該曲已有歌詞或在歌詞滿版時顯示。
  editLyrics,

  /// 進「工具 › 製作歌詞」的該曲編輯頁;有曲目時顯示。
  makeLyrics,

  /// 進「工具 › 更改封面」的該曲編輯頁,新增 / 更換 / 移除都在那裡做。
  editCover;

  IconData get icon => switch (this) {
    hideLyrics => Icons.fullscreen_exit_rounded,
    playMode => Icons.repeat,
    speed => Icons.speed,
    seekStep => Icons.fast_forward,
    lyricsFontSize => Icons.text_fields,
    lyricsTextAlign => Icons.format_align_left,
    addToPlaylist => Icons.playlist_add,
    share => Icons.share_outlined,
    bookmark => Icons.bookmark_add_outlined,
    trackBookmarks => Icons.bookmarks_outlined,
    editLyrics => LyricsMenuAction.edit.icon,
    makeLyrics => ToolKind.lyrics.icon,
    editCover => Icons.image_outlined,
  };

  String label(AppLocalizations l10n) => switch (this) {
    hideLyrics => l10n.lyrics_hide,
    playMode => l10n.player_loop,
    speed => l10n.player_speed,
    seekStep => l10n.player_seek_step,
    lyricsFontSize => l10n.lyrics_font_size,
    lyricsTextAlign => l10n.lyrics_text_align,
    addToPlaylist => l10n.playlist_add_to,
    share => l10n.player_share,
    bookmark => l10n.bookmark_add,
    trackBookmarks => l10n.bookmark_track_list,
    editLyrics => LyricsMenuAction.edit.label(l10n),
    makeLyrics => l10n.tools_lyrics,
    editCover => l10n.cover_edit,
  };

  /// 選單內的分區:滿版 / 播放 / 書籤 / 播放清單與分享 / 歌詞顯示 / 歌詞 / 封面,
  /// 相鄰項目分區不同時以分隔線隔開。
  int get section => switch (this) {
    hideLyrics => 0,
    playMode || speed || seekStep => 1,
    bookmark || trackBookmarks => 2,
    addToPlaylist || share => 3,
    lyricsFontSize || lyricsTextAlign => 4,
    editLyrics || makeLyrics => 5,
    editCover => 6,
  };

  /// 點選後是否保留選單(就地切換狀態,不另開面板)。
  bool get keepsMenuOpen => this == playMode;

  /// 依目前曲目狀態決定是否顯示此項目。[lyricsMode] 為歌詞滿版選單。
  bool isVisible({
    required Track? track,
    required String? trackId,
    required bool hasLyrics,
    required bool lyricsMode,
  }) => switch (this) {
    hideLyrics || playMode => lyricsMode,
    speed || seekStep => true,
    addToPlaylist || bookmark || trackBookmarks => track != null,
    share => lyricsMode && track != null,
    lyricsFontSize ||
    lyricsTextAlign => trackId != null && (!lyricsMode || hasLyrics),
    editLyrics => trackId != null && (lyricsMode || hasLyrics),
    makeLyrics || editCover => trackId != null,
  };

  /// 執行動作。[context]、[ref] 為呼叫端(選單按鈕)的,生命週期不隨選單結束;
  /// [source] 用於記錄從哪個選單觸發。
  void run(
    BuildContext context,
    WidgetRef ref, {
    required AudioPlayerService audio,
    required AnalyticsSource source,
    Track? track,
    String? trackId,
    String title = '',
  }) {
    switch (this) {
      case hideLyrics:
        // 手動退出滿版 = 把預設分頁設回封面;播放頁依設定退回封面,
        // 切歌後也不會再自動跳回滿版。
        ref
            .read(settingsControllerProvider.notifier)
            .setPlayerDefaultTab(PlayerDefaultTab.artwork);
      case playMode:
        final next = audio.playMode.next;
        logAnalyticsAction(
          PlayerAction.playModeChange,
          source: source,
          option: next,
        );
        audio.setPlayMode(next);
      case speed:
        showSpeedSheet(context, audio);
      case seekStep:
        showSeekStepSheet(context);
      case lyricsFontSize:
        showLyricsFontSizeSheet(context);
      case lyricsTextAlign:
        showLyricsTextAlignSheet(context);
      case addToPlaylist:
        if (track != null) showAddToPlaylistSheet(context, ref, track);
      case share:
        // 以選單按鈕的位置作為分享面板的錨點。
        if (track != null) shareTrackFile(context, track.filePath);
      case bookmark:
        if (track != null) {
          showBookmarkDialog(
            context,
            trackId: track.trackId,
            title: track.title,
            // 以點選選單項目的那刻為準:對話框開著時歌還在走。
            position: audio.player.position,
          );
        }
      case trackBookmarks:
        if (track != null) {
          showTrackBookmarksDialog(context, trackId: track.trackId);
        }
      case editLyrics:
        if (trackId != null) {
          runLyricsMenuAction(
            context,
            ref,
            LyricsMenuAction.edit,
            trackId: trackId,
            title: title,
          );
        }
      case makeLyrics:
        if (trackId != null) {
          openToolEditorFromPlayer(
            context,
            tool: ToolKind.lyrics,
            trackId: trackId,
          );
        }
      case editCover:
        if (trackId != null) {
          openToolEditorFromPlayer(
            context,
            tool: ToolKind.cover,
            trackId: trackId,
            track: track,
          );
        }
    }
  }
}
