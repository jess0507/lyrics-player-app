import 'package:flutter/material.dart';
import 'package:seek_player/features/library/library_section_tab_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:seek_player/features/library/folders_page.dart';
import 'package:seek_player/features/library/models/library_section.dart';
import 'package:seek_player/features/library/providers/library_section_controller.dart';
import 'package:seek_player/features/library/widgets/library_section_keep_alive.dart';
import 'package:seek_player/features/library/widgets/library_section_tabs.dart';
import 'package:seek_player/features/library/widgets/library_swipe_pin.dart';
import 'package:seek_player/features/playlists/local_music_playlist_page.dart';
import 'package:seek_player/features/playlists/playlists_page.dart';

/// 「媒體庫」分頁:合併本地音樂、播放清單與資料夾,由頂欄下方的 tag 切換,
/// 也可左右滑動切到相鄰的區塊(內容跟著手指滑,tag 的底色跟著移動)。
///
/// 各區塊各自保有 Scaffold(搜尋頂欄、選單等),整頁放在 [TabBarView] 中;
/// 頂欄與 tag 列以 [LibrarySwipePin] 釘在原位,滑動時只有下方內容在動。
/// 滑出畫面的區塊以 [LibrarySectionKeepAlive] 保留捲動位置、搜尋等狀態。
/// 選中的區塊由 [librarySectionProvider] 持久化,下次開啟沿用。
class LibraryPage extends ConsumerStatefulWidget {
  const LibraryPage({super.key});

  @override
  ConsumerState<LibraryPage> createState() => _LibraryPageState();
}

class _LibraryPageState extends ConsumerState<LibraryPage>
    with SingleTickerProviderStateMixin {
  late final TabController _controller;

  @override
  void initState() {
    super.initState();
    _controller = LibrarySectionTabController(
      length: LibrarySection.values.length,
      initialIndex: ref.read(librarySectionProvider).index,
      vsync: this,
    )..addListener(_onTabChanged);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  /// 點 tag 或滑動換頁後,記住選中的區塊(同一區塊重複通知會被忽略)。
  void _onTabChanged() {
    ref
        .read(librarySectionProvider.notifier)
        .select(LibrarySection.values[_controller.index]);
  }

  @override
  Widget build(BuildContext context) {
    // 區塊若由別處改動,頁面跟著切過去。
    ref.listen(librarySectionProvider, (_, section) {
      if (_controller.index != section.index) {
        _controller.animateTo(section.index);
      }
    });
    final animation = _controller.animation!;

    return TabBarView(
      controller: _controller,
      children: [
        for (final section in LibrarySection.values)
          LibrarySectionKeepAlive(
            child: _buildSection(
              section,
              header: LibrarySwipePin(
                animation: animation,
                index: section.index,
                child: LibrarySectionTabs(controller: _controller),
              ),
              appBarBuilder: (appBar) => PreferredSize(
                preferredSize: appBar.preferredSize,
                child: LibrarySwipePin(
                  animation: animation,
                  index: section.index,
                  child: appBar,
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildSection(
    LibrarySection section, {
    required Widget header,
    required PreferredSizeWidget Function(AppBar appBar) appBarBuilder,
  }) => switch (section) {
    LibrarySection.localMusic => LocalMusicPlaylistPage(
      header: header,
      appBarBuilder: appBarBuilder,
    ),
    LibrarySection.playlists => PlaylistsPage(
      header: header,
      appBarBuilder: appBarBuilder,
    ),
    LibrarySection.folders => FoldersPage(
      header: header,
      appBarBuilder: appBarBuilder,
    ),
  };
}
