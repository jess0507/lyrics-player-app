import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:seek_player/features/mini_player/mini_player.dart';
import 'package:seek_player/gen/assets.gen.dart';
import 'package:seek_player/l10n/app_localizations.dart';
import 'package:seek_player/shared/widgets/svg_icon.dart';

/// 各主分頁的底部導覽容器（使用 go_router 的 StatefulShell 維持各分頁狀態）。
class ScaffoldWithNav extends StatelessWidget {
  const ScaffoldWithNav({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      // 內容延伸到底部導覽列後方,半透明的導覽列才透得出內容。
      // Scaffold 會把導覽列高度放進 body 的 MediaQuery.padding.bottom,
      // 各頁清單據此補底部留白。
      extendBody: true,
      body: navigationShell,
      // 底部導覽不含播放器；mini player 疊在導覽列上方。
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const MiniPlayer(),
          // 半透明毛玻璃:底色帶透明度,再模糊後方內容,避免文字互相干擾。
          ClipRect(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
              child: NavigationBar(
                backgroundColor: scheme.surfaceContainer.withValues(
                  alpha: 0.75,
                ),
                elevation: 0,
                // 比 M3 預設(80)窄一點;label 已無 top padding,可再壓低。
                height: 48,
                selectedIndex: navigationShell.currentIndex,
                // 點擊任一 tab 都回到該分支根頁(不還原上次停留的子頁)。
                onDestinationSelected: (index) {
                  // 分頁都留在 IndexedStack 裡,切走時收起鍵盤
                  // (例如搜尋分頁的輸入框還聚焦著)。
                  FocusManager.instance.primaryFocus?.unfocus();
                  navigationShell.goBranch(index, initialLocation: true);
                },
                destinations: [
                  NavigationDestination(
                    icon: const Icon(Icons.auto_fix_high_outlined),
                    label: l10n.tab_tools,
                  ),
                  // 媒體庫(本地音樂 + 播放清單)。SVG 沒有實心版,選中與否共用
                  // 同一張,顏色由導覽列的 IconTheme 切換。
                  NavigationDestination(
                    icon: SvgIcon(Assets.icon.music),
                    label: l10n.tab_library,
                  ),
                  NavigationDestination(
                    icon: SvgIcon(Assets.icon.search),
                    label: l10n.music_search,
                  ),
                  NavigationDestination(
                    icon: const Icon(Icons.person_outline),
                    label: l10n.tab_profile,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
