import 'package:flutter/material.dart';

class BurgerFloorShadow extends StatelessWidget {
  final double width;
  final double height;

  const BurgerFloorShadow({super.key, this.width = 250, this.height = 42});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(width, height),
      painter: _BurgerShadowPainter(),
    );
  }
}

class _BurgerShadowPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromLTWH(0, 0, size.width, size.height);

    // ظل مركز أغمق شوية في النص
    final corePaint = Paint()
      ..color = Colors.black.withValues(alpha: 0.78)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5);

    // هالة خارجية أوسع وأنعم
    final outerPaint = Paint()
      ..color = Colors.black.withValues(alpha: 0.28)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 26);

    canvas.drawOval(rect.deflate(18), outerPaint);
    canvas.drawOval(rect.deflate(34), corePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
