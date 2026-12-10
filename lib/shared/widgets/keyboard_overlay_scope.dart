import 'package:flutter/material.dart';

/// 讓鍵盤直接蓋在 [child] 上,不擠壓版面。
///
/// Android 視窗是 adjustResize:鍵盤升降的每一 frame 系統都會回報新的
/// viewInsets,`Scaffold` 預設跟著縮放 body、把底部列往上推,整頁因此
/// 每 frame 重新 layout / 重繪(底部導覽列的模糊尤其吃 raster),就會卡。
///
/// 這裡把子樹看到的 viewInsets 凍結為零,頁面完全不知道鍵盤存在。底部
/// padding 也一併固定為 viewPadding.bottom:edge-to-edge 下鍵盤升起時
/// padding.bottom 會縮到零,靠它留白的 SafeArea / 導覽列會跟著跳一截。
///
/// 抽成獨立 widget 讓 MediaQuery 依賴止於此層——鍵盤動畫期間只有本 widget
/// 重建;[child] 是同一個實例、提供的 data 值也不變,子樹維持靜止。
///
/// 只包「頁面」:dialog / bottom sheet 開在 root navigator 上,不在這個
/// 子樹內,仍拿得到真正的 viewInsets,照常避開鍵盤。
class KeyboardOverlayScope extends StatelessWidget {
  const KeyboardOverlayScope({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    return MediaQuery(
      data: mq.copyWith(
        viewInsets: EdgeInsets.zero,
        padding: mq.padding.copyWith(bottom: mq.viewPadding.bottom),
      ),
      child: child,
    );
  }
}
