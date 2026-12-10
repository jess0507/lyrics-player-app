import 'dart:math' as math;

import 'package:flutter/material.dart';

/// 在 [child] 底部補上「被蓋住的高度」,讓置中的內容落在實際看得到的範圍中央。
///
/// 主分頁的內容會延伸到底部導覽列 / mini player 後方,鍵盤也是直接蓋上來
/// (見 `KeyboardOverlayScope`,子樹看到的 viewInsets 被凍結為零),
/// 直接 `Center` 會偏下、甚至被鍵盤擋住。
///
/// 鍵盤高度改從 view 直接讀:只有這個小 widget 隨鍵盤升降重新 layout,
/// 不會像 Scaffold 縮放 body 那樣拖動整頁。
class VisibleAreaPadding extends StatefulWidget {
  const VisibleAreaPadding({super.key, required this.child});

  final Widget child;

  @override
  State<VisibleAreaPadding> createState() => _VisibleAreaPaddingState();
}

class _VisibleAreaPaddingState extends State<VisibleAreaPadding>
    with WidgetsBindingObserver {
  /// 鍵盤實際佔用的高度(邏輯像素)。
  var _keyboardInset = 0.0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _keyboardInset = _readKeyboardInset();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeMetrics() {
    final inset = _readKeyboardInset();
    if (inset == _keyboardInset) return;
    setState(() => _keyboardInset = inset);
  }

  double _readKeyboardInset() {
    final view = View.of(context);
    return view.viewInsets.bottom / view.devicePixelRatio;
  }

  @override
  Widget build(BuildContext context) {
    // 底部導覽列 / mini player 的高度(Scaffold 的 extendBody 放進 padding.bottom)。
    // 鍵盤是蓋在它們上面,兩者取較大的那個即可,不相加。
    final bottomBar = MediaQuery.paddingOf(context).bottom;
    return Padding(
      padding: EdgeInsets.only(bottom: math.max(bottomBar, _keyboardInset)),
      child: widget.child,
    );
  }
}
