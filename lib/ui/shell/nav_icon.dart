import 'package:flutter/material.dart';

enum NavIconKind { home, spending, savings, invest, salary }

/// Renders the exact 24x24 thin-stroke icons from the Emerald Ledger prototype.
class NavIcon extends StatelessWidget {
  const NavIcon({
    super.key,
    required this.kind,
    required this.color,
    this.size = 20,
  });

  final NavIconKind kind;
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size.square(size),
      painter: _NavIconPainter(kind: kind, color: color),
    );
  }
}

class _NavIconPainter extends CustomPainter {
  const _NavIconPainter({required this.kind, required this.color});

  final NavIconKind kind;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final sx = size.width / 24.0;
    final sy = size.height / 24.0;
    canvas.save();
    canvas.scale(sx, sy);

    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.9
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final fill = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    switch (kind) {
      case NavIconKind.home:
        final roof = Path()
          ..moveTo(3, 10.5)
          ..lineTo(12, 3)
          ..lineTo(21, 10.5);
        final body = Path()
          ..moveTo(5, 9.5)
          ..lineTo(5, 20)
          ..lineTo(19, 20)
          ..lineTo(19, 9.5);
        canvas.drawPath(roof, stroke);
        canvas.drawPath(body, stroke);

      case NavIconKind.spending:
        final receipt = Path()
          ..moveTo(4, 2)
          ..lineTo(4, 22)
          ..lineTo(6, 21)
          ..lineTo(8, 22)
          ..lineTo(10, 21)
          ..lineTo(12, 22)
          ..lineTo(14, 21)
          ..lineTo(16, 22)
          ..lineTo(18, 21)
          ..lineTo(20, 22)
          ..lineTo(20, 2)
          ..lineTo(18, 3)
          ..lineTo(16, 2)
          ..lineTo(14, 3)
          ..lineTo(12, 2)
          ..lineTo(10, 3)
          ..lineTo(8, 2)
          ..lineTo(6, 3)
          ..close();
        canvas.drawPath(receipt, stroke);
        canvas.drawLine(const Offset(8, 7), const Offset(16, 7), stroke);
        canvas.drawLine(const Offset(8, 11), const Offset(16, 11), stroke);
        canvas.drawLine(const Offset(8, 15), const Offset(13, 15), stroke);

      case NavIconKind.savings:
        final piggy = Path()
          ..moveTo(19, 5)
          ..cubicTo(17.5, 5, 16.2, 6.4, 16, 7)
          ..cubicTo(12.5, 5.5, 5, 6.7, 5, 12)
          ..cubicTo(5, 13.8, 5, 15, 7, 16.5)
          ..lineTo(7, 20)
          ..lineTo(11, 20)
          ..lineTo(11, 18)
          ..lineTo(14, 18)
          ..lineTo(14, 20)
          ..lineTo(18, 20)
          ..lineTo(18, 16)
          ..cubicTo(19, 15.5, 19.7, 15, 20, 14)
          ..lineTo(22, 14)
          ..lineTo(22, 10)
          ..lineTo(20, 10)
          ..cubicTo(20, 9, 19.5, 8.5, 19, 8)
          ..close();
        canvas.drawPath(piggy, stroke);
        canvas.drawCircle(const Offset(15, 11), 1.0, fill);

      case NavIconKind.invest:
        final line = Path()
          ..moveTo(2, 17)
          ..lineTo(8.5, 10.5)
          ..lineTo(13.5, 15.5)
          ..lineTo(22, 7);
        final head = Path()
          ..moveTo(16, 7)
          ..lineTo(22, 7)
          ..lineTo(22, 13);
        canvas.drawPath(line, stroke);
        canvas.drawPath(head, stroke);

      case NavIconKind.salary:
        final card = RRect.fromRectAndRadius(
          const Rect.fromLTWH(3, 4, 18, 16),
          const Radius.circular(2),
        );
        canvas.drawRRect(card, stroke);
        canvas.drawLine(const Offset(3, 10), const Offset(21, 10), stroke);
        canvas.drawLine(const Offset(8, 15), const Offset(11, 15), stroke);
    }

    canvas.restore();
  }

  @override
  bool shouldRepaint(_NavIconPainter oldDelegate) =>
      oldDelegate.kind != kind || oldDelegate.color != color;
}
