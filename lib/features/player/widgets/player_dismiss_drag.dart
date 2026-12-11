import 'package:flutter/material.dart';
import 'package:seek_player/features/player/player_page_route.dart';

/// 讓播放頁可以「往下拖曳收回」:頁面跟著手指下移,放手後依位置 / 速度
/// 收回成 mini player 或彈回原位。
///
/// 內層可垂直捲動的區域(歌詞)會先贏得手勢,不受影響;須放在
/// [PlayerPageRoute] 之內,否則不作用。
class PlayerDismissDrag extends StatefulWidget {
  const PlayerDismissDrag({super.key, required this.child, this.onDismissed});

  final Widget child;

  /// 拖曳放手後確定收回播放頁時呼叫。
  final VoidCallback? onDismissed;

  @override
  State<PlayerDismissDrag> createState() => _PlayerDismissDragState();
}

class _PlayerDismissDragState extends State<PlayerDismissDrag> {
  PlayerPageRoute? _route;

  /// 正在拖曳的 route;沒有拖曳進行中時為 null。
  PlayerPageRoute? _dragging;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final route = ModalRoute.of(context);
    _route = route is PlayerPageRoute ? route : null;
  }

  @override
  void dispose() {
    // 拖曳途中被移除時也要結束手勢,否則 navigator 會一直停在手勢狀態。
    _dragging?.endDismissDrag(0);
    super.dispose();
  }

  void _end(double velocity) {
    final route = _dragging;
    if (route == null) return;
    _dragging = null;
    if (route.endDismissDrag(velocity)) widget.onDismissed?.call();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onVerticalDragStart: (_) {
        final route = _route;
        if (route == null || !route.canStartDismissDrag) return;
        route.startDismissDrag();
        _dragging = route;
      },
      onVerticalDragUpdate: (details) {
        final height = context.size?.height ?? 0;
        if (height <= 0) return;
        _dragging?.updateDismissDrag((details.primaryDelta ?? 0) / height);
      },
      onVerticalDragEnd: (details) => _end(details.primaryVelocity ?? 0),
      onVerticalDragCancel: () => _end(0),
      child: widget.child,
    );
  }
}
