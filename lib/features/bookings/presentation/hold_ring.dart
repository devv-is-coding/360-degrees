import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// A full turn that empties as time runs out: [left] of it, from 1 to 0, is still drawn.
class HoldRing extends StatelessWidget {
  const HoldRing({required this.left, super.key});

  final double left;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return CustomPaint(
      size: const Size.square(52),
      painter: _RingPainter(
        left: left,
        color: scheme.primary,
        track: scheme.surfaceContainerHighest,
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  const _RingPainter({
    required this.left,
    required this.color,
    required this.track,
  });

  static const double _width = 6;

  final double left;
  final Color color;
  final Color track;

  @override
  void paint(Canvas canvas, Size size) {
    final ring = (Offset.zero & size).deflate(_width / 2);
    final pen = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = _width
      ..strokeCap = StrokeCap.round;
    canvas.drawOval(ring, pen..color = track);
    // Empties clockwise, so what is left ends at twelve o'clock.
    canvas.drawArc(
      ring,
      -math.pi / 2,
      -2 * math.pi * left,
      false,
      pen..color = color,
    );
  }

  @override
  bool shouldRepaint(_RingPainter oldDelegate) =>
      oldDelegate.left != left ||
      oldDelegate.color != color ||
      oldDelegate.track != track;
}
