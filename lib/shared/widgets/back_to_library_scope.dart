import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// 「媒體庫」在底部導覽的分支索引(見 app_router 的 branches 順序)。
const int kLibraryBranchIndex = 0;

/// 把「媒體庫」當成首頁:在工具 / 搜尋 / 個人分頁的根頁按系統返回鍵時,
/// 先切回媒體庫分頁而不是直接離開 app;在媒體庫根頁再按一次才離開。
///
/// 必須包在 shell 這一層([ScaffoldWithNav]),不能包在各分支的根頁:
/// go_router 的返回鍵先找「還能 pop」的 navigator,分支停在根頁時不能 pop,
/// 於是改問 root navigator 上的 shell 頁 —— 只有註冊在 shell 頁上的
/// [PopScope] 才會被問到,包在分支根頁的永遠不會被呼叫。
/// 分頁內還有子頁時返回鍵會先關掉子頁,不受這裡影響。
class BackToLibraryScope extends StatelessWidget {
  const BackToLibraryScope({
    super.key,
    required this.navigationShell,
    required this.child,
  });

  final StatefulNavigationShell navigationShell;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final onLibrary = navigationShell.currentIndex == kLibraryBranchIndex;
    return PopScope(
      canPop: onLibrary,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        // 分頁都留在 IndexedStack 裡,切走時收起鍵盤(與點選導覽列一致)。
        FocusManager.instance.primaryFocus?.unfocus();
        navigationShell.goBranch(kLibraryBranchIndex, initialLocation: true);
      },
      // Android 的預測式返回(targetSdk 36 預設開啟)只在 framework 回報
      // 「我會處理返回」時才把返回鍵送進 Flutter,否則系統直接關掉 app。
      // 分支的 navigator 退回根頁時會回報「不處理」,蓋掉上面 PopScope 的回報,
      // 所以不在媒體庫分頁時把這類通知改成「會處理」。
      child: NotificationListener<NavigationNotification>(
        onNotification: (notification) {
          if (onLibrary || notification.canHandlePop) return false;
          const NavigationNotification(canHandlePop: true).dispatch(context);
          return true;
        },
        child: child,
      ),
    );
  }
}
