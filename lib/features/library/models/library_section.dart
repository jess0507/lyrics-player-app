import 'package:seek_player/l10n/app_localizations.dart';

/// 「媒體庫」分頁上方 tag 切換的區塊;宣告順序即顯示順序。
enum LibrarySection {
  localMusic,
  playlists,
  folders;

  String label(AppLocalizations l10n) => switch (this) {
    localMusic => l10n.library_songs,
    playlists => l10n.tab_playlists,
    folders => l10n.library_folders,
  };
}
