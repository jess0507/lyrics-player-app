import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// 「媒體庫」在底部導覽的分支索引(見 app_router 的 branches 順序)。
const int kLibraryBranchIndex = 1;

/// 包住工具 / 搜尋 / 個人分頁的根頁:在這些分頁的根頁按系統返回鍵時,
/// 先切回「媒體庫」分頁而不是直接離開 app;在媒體庫根頁再按一次才離開。
///
/// 必須放在分支自己的 navigator 裡(包根頁,而不是包整個 shell):
/// go_router 的返回鍵只問最內層的 navigator,包在 shell 外層攔不到。
/// 分頁內還有子頁時返回鍵會先關掉子頁,不受這裡影響。
class BackToLibraryScope extends StatelessWidget {
  const BackToLibraryScope({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        // 分頁都留在 IndexedStack 裡,切走時收起鍵盤(與點選導覽列一致)。
        FocusManager.instance.primaryFocus?.unfocus();
        StatefulNavigationShell.of(
          context,
        ).goBranch(kLibraryBranchIndex, initialLocation: true);
      },
      child: child,
    );
  }
}
