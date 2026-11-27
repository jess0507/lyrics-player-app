import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:seek_player/core/analytics/analytics_events.dart';
import 'package:seek_player/core/analytics/analytics_reporter.dart';
import 'package:seek_player/core/audio/audio_player_service.dart';
import 'package:seek_player/features/bookmarks/widgets/bookmark_dialog.dart';
import 'package:seek_player/features/bookmarks/widgets/track_bookmarks_dialog.dart';
import 'package:seek_player/features/lyrics/providers/track_lyrics_provider.dart';
import 'package:seek_player/features/music_list/models/track.dart';
import 'package:seek_player/features/music_list/providers/music_library.dart';
import 'package:seek_player/features/player/services/open_tool_editor.dart';
import 'package:seek_player/features/player/widgets/lyrics_font_size_sheet.dart';
import 'package:seek_player/features/player/widgets/lyrics_menu_action.dart';
import 'package:seek_player/features/player/widgets/lyrics_text_align_sheet.dart';
import 'package:seek_player/features/player/widgets/seek_step_slider.dart';
import 'package:seek_player/features/player/widgets/speed_button.dart';
import 'package:seek_player/features/playlists/widgets/add_to_playlist_sheet.dart';
import 'package:seek_player/features/tools/models/tool_kind.dart';
import 'package:seek_player/l10n/app_localizations.dart';

/// 次控制列「更多」選單中,播放器層級的動作項目。宣告順序即顯示順序,
/// 與歌詞滿版選單([LyricsModeMenu])一致;次控制列已直接顯示的播放模式、
/// 分享不重複列在這裡。
enum _PlayerMenuAction {
  speed,

  seekStep,

  /// 記下當下播放位置並開啟加入書籤對話框;曲目能在音樂庫對應到時顯示
  /// (書籤頁只列音樂庫內的曲目)。
  bookmark,

  /// 開啟「這首歌的書籤」對話框,列出該曲既有的書籤;顯示條件同 [bookmark]。
  trackBookmarks,

  addToPlaylist,

  /// 歌詞字體大小;有曲目時顯示。
  lyricsFontSize,

  /// 歌詞對齊方式(左 / 中 / 右);有曲目時顯示。
  lyricsTextAlign,

  /// 開啟歌詞文字編輯頁([LyricsEditPage]);該曲已有歌詞時顯示。
  editLyrics,

  /// 進「工具 › 製作歌詞」的該曲編輯頁;有曲目時顯示。
  makeLyrics,

  /// 進「工具 › 更改封面」的該曲編輯頁,新增 / 更換 / 移除都在那裡做。
  editCover;

  IconData get icon => switch (this) {
    speed => Icons.speed,
    seekStep => Icons.fast_forward,
    lyricsFontSize => Icons.text_fields,
    lyricsTextAlign => Icons.format_align_left,
    addToPlaylist => Icons.playlist_add,
    bookmark => Icons.bookmark_add_outlined,
    trackBookmarks => Icons.bookmarks_outlined,
    editLyrics => LyricsMenuAction.edit.icon,
    makeLyrics => ToolKind.lyrics.icon,
    editCover => Icons.image_outlined,
  };

  String label(AppLocalizations l10n) => switch (this) {
    speed => l10n.player_speed,
    seekStep => l10n.player_seek_step,
    lyricsFontSize => l10n.lyrics_font_size,
    lyricsTextAlign => l10n.lyrics_text_align,
    addToPlaylist => l10n.playlist_add_to,
    bookmark => l10n.bookmark_add,
    trackBookmarks => l10n.bookmark_track_list,
    editLyrics => LyricsMenuAction.edit.label(l10n),
    makeLyrics => l10n.tools_lyrics,
    editCover => l10n.cover_edit,
  };

  /// 選單內的分區:播放 / 書籤 / 播放清單 / 歌詞顯示 / 歌詞 / 封面,相鄰項目分區不同時以分隔線隔開。
  int get section => switch (this) {
    speed || seekStep => 0,
    bookmark || trackBookmarks => 1,
    addToPlaylist => 2,
    lyricsFontSize || lyricsTextAlign => 3,
    editLyrics || makeLyrics => 4,
    editCover => 5,
  };

  /// 依目前曲目狀態決定是否顯示此項目。
  bool isVisible({
    required Track? track,
    required String? trackId,
    required bool hasLyrics,
  }) => switch (this) {
    speed || seekStep => true,
    addToPlaylist || bookmark || trackBookmarks => track != null,
    editLyrics => trackId != null && hasLyrics,
    lyricsFontSize ||
    lyricsTextAlign ||
    makeLyrics ||
    editCover => trackId != null,
  };

  void run(
    BuildContext context,
    WidgetRef ref, {
    required AudioPlayerService audio,
    Track? track,
    String? trackId,
    String title = '',
  }) {
    switch (this) {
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

void showSecondaryControlsMenuSheet(
  BuildContext context,
  WidgetRef ref, {
  required AudioPlayerService audio,
  String? trackId,
  String? title,
}) {
  showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    // 解除預設最大高度(螢幕 9/16),依內容撐高,項目多時不會 overflow。
    isScrollControlled: true,
    builder: (sheetContext) => _SecondaryControlsMenuSheet(
      parentContext: context,
      parentRef: ref,
      audio: audio,
      trackId: trackId,
      title: title ?? '',
    ),
  );
}

class _SecondaryControlsMenuSheet extends ConsumerWidget {
  const _SecondaryControlsMenuSheet({
    required this.parentContext,
    required this.parentRef,
    required this.audio,
    required this.title,
    this.trackId,
  });

  /// 呼叫端(控制列)的 context 與 ref,用來開啟後續面板,生命週期不隨本表單結束。
  final BuildContext parentContext;
  final WidgetRef parentRef;

  final AudioPlayerService audio;
  final String title;
  final String? trackId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;

    // 只有能在音樂庫對應到曲目時才提供「加入播放清單」。
    final id = trackId;
    final tracks = ref.watch(musicLibraryProvider).valueOrNull ?? const [];
    final trackIndex = id == null
        ? -1
        : tracks.indexWhere((t) => t.trackId == id);
    final track = trackIndex < 0 ? null : tracks[trackIndex];
    final hasLyrics =
        id != null &&
        (ref.watch(trackLyricsProvider(id)).valueOrNull?.isNotEmpty ?? false);

    final actions = [
      for (final action in _PlayerMenuAction.values)
        if (action.isVisible(track: track, trackId: id, hasLyrics: hasLyrics))
          action,
    ];

    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final (index, action) in actions.indexed) ...[
            if (index > 0 && actions[index - 1].section != action.section)
              const Divider(height: 8),
            ListTile(
              leading: Icon(action.icon),
              title: Text(action.label(l10n)),
              // 先關閉選單,再以呼叫端 context/ref 執行對應動作。
              onTap: () {
                logAnalyticsAction(
                  PlayerAction.menuSelect,
                  source: AnalyticsSource.moreMenu,
                  option: action,
                );
                Navigator.of(context).pop();
                action.run(
                  parentContext,
                  parentRef,
                  audio: audio,
                  track: track,
                  trackId: trackId,
                  title: title,
                );
              },
            ),
          ],
        ],
      ),
    );
  }
}
