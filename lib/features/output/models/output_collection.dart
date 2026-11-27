import 'package:flutter/material.dart';
import 'package:seek_player/gen/assets.gen.dart';
import 'package:seek_player/l10n/app_localizations.dart';
import 'package:seek_player/shared/widgets/svg_icon.dart';

/// 工具頁「產出」區列出的集合。[name] 同時作為路由片段
/// (`/tools/output/tasks`、`/tools/output/lyrics`、`/tools/output/bookmarks`);
/// 宣告順序即顯示順序。
enum OutputCollection {
  tasks(Color(0xFF3B82F6)),
  lyrics(Color(0xFF10B981)),
  bookmarks(Color(0xFFF59E0B));

  const OutputCollection(this.accent);

  /// 工具頁卡片 icon 的主色,與工具卡片的顏色錯開。
  final Color accent;

  /// 列表前方的 icon;歌詞沿用底部導覽「播放清單」的 app logo SVG。
  Widget get icon => switch (this) {
    tasks => const Icon(Icons.pending_actions_outlined),
    lyrics => SvgIcon(Assets.icon.appLogoSvg),
    bookmarks => const Icon(Icons.bookmarks_outlined),
  };

  String label(AppLocalizations l10n) => switch (this) {
    tasks => l10n.output_tasks,
    lyrics => l10n.output_lyrics,
    bookmarks => l10n.output_bookmarks,
  };

  /// 工具頁卡片的數量說明:書籤以「個」計,其餘以曲數計。
  String countLabel(AppLocalizations l10n, int count) => switch (this) {
    tasks || lyrics => l10n.playlist_track_count(count),
    bookmarks => l10n.bookmark_count(count),
  };

  /// 集合沒有曲目時,工具頁卡片長按顯示的說明。
  String emptyLabel(AppLocalizations l10n) => switch (this) {
    tasks => l10n.output_tasks_empty,
    lyrics => l10n.output_lyrics_empty,
    bookmarks => l10n.output_bookmarks_empty,
  };
}
