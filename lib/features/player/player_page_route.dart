import 'package:flutter/material.dart';

/// 全螢幕播放頁的 route:淡入並略微上移地出現,並支援「往下拖曳收回」。
///
/// 拖曳時直接改 route 自己的動畫進度(做法比照 `CupertinoPageRoute` 的
/// 返回手勢):進度離開 1.0 後 route 會暫時變成非不透明,下層頁面才會被
/// 畫出來;放手後依位置 / 速度決定收回或彈回原位。
class PlayerPageRoute extends PageRouteBuilder<void> {
  PlayerPageRoute({required WidgetBuilder builder})
    : super(
        transitionDuration: const Duration(milliseconds: 300),
        reverseTransitionDuration: const Duration(milliseconds: 250),
        pageBuilder: (context, animation, secondaryAnimation) =>
            builder(context),
      );

  /// 放手時往下的速度超過這個值(px/s)就直接收回。
  static const _flingVelocity = 700.0;

  /// 放手時已拖過頁面高度的這個比例就收回。
  static const _dismissFraction = 0.3;

  static const _settleDuration = Duration(milliseconds: 200);

  /// 開啟 / 一般返回時頁面上下移動的距離(佔頁面高度的比例);
  /// 其餘靠淡入淡出銜接。
  static const _fadeSlideFraction = 0.12;

  @override
  Widget buildTransitions(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    // 淡入淡出在所有情況都跟著進度走(含拖曳):越往下越透明。
    // 位置則分兩種:拖曳中與進度線性對應,頁面才會跟著手指走;
    // 開啟 / 一般返回只上下移動一小段。兩者在進度 1.0(完整展開)時
    // 畫面一致,切換不會跳動。
    final dragging = navigator?.userGestureInProgress ?? false;
    final opacity = animation.drive(CurveTween(curve: Curves.easeOut));
    final Animation<Offset> position;
    if (dragging) {
      position = animation.drive(
        Tween(begin: const Offset(0, 1), end: Offset.zero),
      );
    } else {
      position = animation.drive(
        Tween(
          begin: const Offset(0, _fadeSlideFraction),
          end: Offset.zero,
        ).chain(CurveTween(curve: Curves.easeOutCubic)),
      );
    }
    return SlideTransition(
      position: position,
      child: FadeTransition(opacity: opacity, child: child),
    );
  }

  /// 頁面已完整展開、位於最上層且沒有其他手勢進行中時才能開始拖曳。
  bool get canStartDismissDrag =>
      isCurrent &&
      controller?.status == AnimationStatus.completed &&
      !(navigator?.userGestureInProgress ?? true);

  void startDismissDrag() {
    navigator?.didStartUserGesture();
  }

  /// [fractionDelta] 為這次移動量佔頁面高度的比例,往下為正。
  void updateDismissDrag(double fractionDelta) {
    final controller = this.controller;
    if (controller == null) return;
    controller.value = (controller.value - fractionDelta).clamp(0.0, 1.0);
  }

  /// 結束拖曳;[velocity] 為放手時的垂直速度(px/s,往下為正)。
  /// 回傳是否收回了播放頁。
  bool endDismissDrag(double velocity) {
    final controller = this.controller;
    final navigator = this.navigator;
    if (controller == null || navigator == null) return false;

    final bool dismiss;
    if (velocity.abs() >= _flingVelocity) {
      dismiss = velocity > 0;
    } else {
      dismiss = controller.value < 1 - _dismissFraction;
    }

    if (dismiss) {
      if (isCurrent) navigator.pop();
      // pop 會以預設方式反向播放,這裡改成從目前位置接續的收尾動畫。
      if (controller.isAnimating) {
        controller.animateBack(
          0,
          duration: _settleDuration,
          curve: Curves.easeOut,
        );
      }
    } else {
      controller.animateTo(1, duration: _settleDuration, curve: Curves.easeOut);
    }

    // 收尾動畫結束才算手勢結束,期間轉場維持線性,頁面位置不會跳動。
    if (controller.isAnimating) {
      late final AnimationStatusListener listener;
      listener = (status) {
        controller.removeStatusListener(listener);
        navigator.didStopUserGesture();
      };
      controller.addStatusListener(listener);
    } else {
      navigator.didStopUserGesture();
    }
    return dismiss;
  }
}
