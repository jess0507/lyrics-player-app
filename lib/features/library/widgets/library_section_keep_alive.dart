import 'package:flutter/material.dart';

/// 讓 TabBarView 中滑出畫面的區塊不被銷毀,保留捲動位置、搜尋等狀態。
class LibrarySectionKeepAlive extends StatefulWidget {
  const LibrarySectionKeepAlive({super.key, required this.child});

  final Widget child;

  @override
  State<LibrarySectionKeepAlive> createState() =>
      _LibrarySectionKeepAliveState();
}

class _LibrarySectionKeepAliveState extends State<LibrarySectionKeepAlive>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return widget.child;
  }
}
