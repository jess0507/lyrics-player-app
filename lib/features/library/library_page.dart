import 'package:flutter/material.dart';
import 'package:seek_player/features/library/library_section_tab_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:seek_player/features/library/folders_page.dart';
import 'package:seek_player/features/library/models/library_section.dart';
import 'package:seek_player/features/library/providers/library_section_controller.dart';
import 'package:seek_player/features/library/widgets/library_collapsing_app_bar.dart';
import 'package:seek_player/features/library/widgets/library_section_keep_alive.dart';
import 'package:seek_player/features/library/widgets/library_section_tabs.dart';
import 'package:seek_player/features/library/widgets/library_section_tabs_trailing.dart';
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
///
/// 清單往下捲時頂欄收起(tag 列留著)、往上捲時再出現;收合狀態由各區塊共用,
/// 左右滑動時頂欄才不會忽高忽低。
class LibraryPage extends ConsumerStatefulWidget {
  const LibraryPage({super.key});

  @override
  ConsumerState<LibraryPage> createState() => _LibraryPageState();
}

class _LibraryPageState extends ConsumerState<LibraryPage>
    with TickerProviderStateMixin {
  late final TabController _controller;

  /// 頂欄的顯示程度(1 顯示、0 收起),三個區塊共用。
  late final AnimationController _barVisibility;

  @override
  void initState() {
    super.initState();
    _controller = LibrarySectionTabController(
      length: LibrarySection.values.length,
      initialIndex: ref.read(librarySectionProvider).index,
      vsync: this,
    )..addListener(_onTabChanged);
    _barVisibility = AnimationController(
      value: 1,
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    _barVisibility.dispose();
    super.dispose();
  }

  /// 點 tag 或滑動換頁後,記住選中的區塊(同一區塊重複通知會被忽略)。
  void _onTabChanged() {
    // 換到的區塊可能短到無法捲動,頂欄會叫不回來,所以換頁時一律顯示。
    _showBar();
    ref
        .read(librarySectionProvider.notifier)
        .select(LibrarySection.values[_controller.index]);
  }

  void _showBar() {
    if (_barVisibility.status == AnimationStatus.dismissed ||
        _barVisibility.status == AnimationStatus.reverse) {
      _barVisibility.forward();
    }
  }

  void _hideBar() {
    if (_barVisibility.status == AnimationStatus.completed ||
        _barVisibility.status == AnimationStatus.forward) {
      _barVisibility.reverse();
    }
  }

  /// 各區塊清單的垂直捲動:往下捲收起頂欄,往上捲顯示。
  bool _onScroll(ScrollUpdateNotification notification) {
    final metrics = notification.metrics;
    // 略過 tag 列 / 換頁的水平捲動,以及超出邊界的回彈。
    if (metrics.axis != Axis.vertical || metrics.outOfRange) return false;
    final delta = notification.scrollDelta ?? 0;
    if (delta < 0) {
      // 只有手指往上拖才叫回頂欄;放手後的慣性、回彈或清單高度變動造成的
      // 位移(沒有 dragDetails)不算,收起後就維持收起。
      if (notification.dragDetails != null) _showBar();
    } else if (delta > 0 &&
        // 剛離開頂端時先不收;收起後清單會變高,剩餘可捲距離不夠一個頂欄
        // 高度時也不收,免得捲動位置被推回、頂欄又彈出來。
        metrics.pixels > kToolbarHeight &&
        metrics.extentAfter > kToolbarHeight) {
      _hideBar();
    }
    return false;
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

    return NotificationListener<ScrollUpdateNotification>(
      onNotification: _onScroll,
      child: TabBarView(
        controller: _controller,
        children: [
          for (final section in LibrarySection.values)
            LibrarySectionKeepAlive(
              child: _buildSection(
                section,
                headerBuilder: ({trailing}) => LibrarySwipePin(
                  animation: animation,
                  index: section.index,
                  child: LibrarySectionTabs(
                    controller: _controller,
                    trailing: trailing == null
                        ? null
                        : LibrarySectionTabsTrailing(
                            animation: animation,
                            index: section.index,
                            child: trailing,
                          ),
                  ),
                ),
                appBarBuilder: (appBar) => PreferredSize(
                  preferredSize: appBar.preferredSize,
                  child: LibrarySwipePin(
                    animation: animation,
                    index: section.index,
                    child: LibraryCollapsingAppBar(
                      visibility: _barVisibility,
                      child: appBar,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildSection(
    LibrarySection section, {
    // tag 列;區塊可帶 trailing 把自己的動作按鈕放在 tag 列最右側。
    required Widget Function({Widget? trailing}) headerBuilder,
    required PreferredSizeWidget Function(AppBar appBar) appBarBuilder,
  }) => switch (section) {
    LibrarySection.localMusic => LocalMusicPlaylistPage(
      headerBuilder: headerBuilder,
      appBarBuilder: appBarBuilder,
    ),
    LibrarySection.playlists => PlaylistsPage(
      header: headerBuilder(),
      appBarBuilder: appBarBuilder,
    ),
    LibrarySection.folders => FoldersPage(
      header: headerBuilder(),
      appBarBuilder: appBarBuilder,
    ),
  };
}
