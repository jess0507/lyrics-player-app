import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:seek_player/features/library/widgets/songs_rescan_on_return.dart';
import 'package:seek_player/features/mini_player/mini_player.dart';
import 'package:seek_player/gen/assets.gen.dart';
import 'package:seek_player/l10n/app_localizations.dart';
import 'package:seek_player/shared/theme/app_theme.dart';
import 'package:seek_player/shared/widgets/back_to_library_scope.dart';
import 'package:seek_player/shared/widgets/keyboard_overlay_scope.dart';
import 'package:seek_player/shared/widgets/svg_icon.dart';
import 'package:seek_player/shared/widgets/nav_selected_icon.dart';

/// 各主分頁的底部導覽容器（使用 go_router 的 StatefulShell 維持各分頁狀態）。
class ScaffoldWithNav extends StatelessWidget {
  const ScaffoldWithNav({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    // 鍵盤直接蓋在頁面與底部列上:body 不縮放、mini player / 導覽列也不會
    // 被推到鍵盤上方(含底部安全區留白固定,見 [KeyboardOverlayScope])。
    return KeyboardOverlayScope(
      child: Scaffold(
        // 內容延伸到底部導覽列後方,半透明的導覽列才透得出內容。
        // Scaffold 會把導覽列高度放進 body 的 MediaQuery.padding.bottom,
        // 各頁清單據此補底部留白。
        extendBody: true,
        // 媒體庫當首頁:其他分頁的根頁按返回鍵先回媒體庫。
        body: BackToLibraryScope(
          navigationShell: navigationShell,
          // 回到媒體庫且停在歌曲區塊時,靜默重掃一次音樂庫。
          child: SongsRescanOnReturn(
            onLibrary: navigationShell.currentIndex == kLibraryBranchIndex,
            child: navigationShell,
          ),
        ),
        // 底部導覽不含播放器；mini player 疊在導覽列上方。
        bottomNavigationBar: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const MiniPlayer(),
            // 底色與頁面同色、不畫分隔線,讓導覽列融進頁面;保留些微透明與模糊,
            // 內容捲到後方時仍透得出一點層次,又不干擾 icon。
            ClipRect(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                child: NavigationBar(
                  backgroundColor: AppTheme.pageColor(
                    scheme,
                  ).withValues(alpha: 0.88),
                  elevation: 0,
                  // 只顯示 icon(label 改當 tooltip / 語意標籤),高度比 M3 預設(80)矮。
                  height: 52,
                  labelBehavior: NavigationDestinationLabelBehavior.alwaysHide,
                  selectedIndex: navigationShell.currentIndex,
                  // 點擊任一 tab 都回到該分支根頁(不還原上次停留的子頁)。
                  onDestinationSelected: (index) {
                    // 分頁都留在 IndexedStack 裡,切走時收起鍵盤
                    // (例如搜尋分頁的輸入框還聚焦著)。
                    FocusManager.instance.primaryFocus?.unfocus();
                    navigationShell.goBranch(index, initialLocation: true);
                  },
                  // 未選中:淡灰線條 icon;選中:同一個圖形填滿 + 主題色偏移陰影。
                  // 每個分頁都挑有「線條 / 實心」成對的圖形,選中時才看得出填滿。
                  destinations: [
                    // 媒體庫(本地音樂 + 播放清單):沿用 app logo 的音符,
                    // 未選中為線條版、選中為原本的實心版。
                    NavigationDestination(
                      icon: SvgIcon(Assets.icon.musicOutline),
                      selectedIcon: NavSelectedIcon(
                        child: SvgIcon(Assets.icon.music),
                      ),
                      label: l10n.tab_library,
                    ),
                    // 搜尋沿用原本的放大鏡,選中時換成鏡片填滿的版本。
                    NavigationDestination(
                      icon: SvgIcon(Assets.icon.search),
                      selectedIcon: NavSelectedIcon(
                        child: SvgIcon(Assets.icon.searchFilled),
                      ),
                      label: l10n.music_search,
                    ),
                    // 工具:自繪的星芒,尖角改成圓頭(Material 的 auto_awesome 太尖)。
                    NavigationDestination(
                      icon: SvgIcon(Assets.icon.sparkleOutline),
                      selectedIcon: NavSelectedIcon(
                        child: SvgIcon(Assets.icon.sparkleFilled),
                      ),
                      label: l10n.tab_tools,
                    ),
                    NavigationDestination(
                      icon: const Icon(Icons.person_outline_rounded),
                      selectedIcon: const NavSelectedIcon(
                        child: Icon(Icons.person_rounded),
                      ),
                      label: l10n.tab_profile,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
