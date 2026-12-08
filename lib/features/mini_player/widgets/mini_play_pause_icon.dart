import 'package:flutter/material.dart';

/// Mini player 播放鍵中央的播放 / 暫停圖示。
///
/// Material 內建的 `play_arrow_rounded` 圓角偏小，這裡自行繪製：
/// 三角形三個角、暫停的兩條直槓都用大圓角，視覺上更圓潤。
/// 顏色取自外層的 [IconTheme](例如 `IconButton.color`)。
class MiniPlayPauseIcon extends StatelessWidget {
  const MiniPlayPauseIcon({super.key, required this.playing, this.size = 20});

  /// 播放中顯示暫停圖示，否則顯示播放圖示。
  final bool playing;

  final double size;

  @override
  Widget build(BuildContext context) {
    final color =
        IconTheme.of(context).color ?? Theme.of(context).colorScheme.primary;
    return CustomPaint(
      size: Size.square(size),
      painter: _PlayPausePainter(playing: playing, color: color),
    );
  }
}

class _PlayPausePainter extends CustomPainter {
  const _PlayPausePainter({required this.playing, required this.color});

  final bool playing;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    // 以 20x20 為設計座標，依實際大小等比縮放。
    canvas.scale(size.width / 20, size.height / 20);

    if (playing) {
      final paint = Paint()..color = color;
      const radius = Radius.circular(2.25);
      canvas
        ..drawRRect(RRect.fromLTRBR(4.5, 3.5, 9, 16.5, radius), paint)
        ..drawRRect(RRect.fromLTRBR(11, 3.5, 15.5, 16.5, radius), paint);
      return;
    }

    // 填滿 + 同色粗描邊(round join)，把三角形的三個尖角磨成圓角。
    final fill = Paint()..color = color;
    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5
      ..strokeJoin = StrokeJoin.round;
    // 三角形重心偏左，整體略往右移，視覺上才會置中。
    final path = Path()
      ..moveTo(7.5, 5.5)
      ..lineTo(15, 10)
      ..lineTo(7.5, 14.5)
      ..close();
    canvas
      ..drawPath(path, fill)
      ..drawPath(path, stroke);
  }

  @override
  bool shouldRepaint(_PlayPausePainter oldDelegate) =>
      oldDelegate.playing != playing || oldDelegate.color != color;
}
