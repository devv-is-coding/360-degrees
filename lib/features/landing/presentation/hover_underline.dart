import 'package:material_ui/material_ui.dart';

/// A thin line under [child] in [color], [drawn] from 0 (none) to 1 (its full width), starting
/// from the left. The line takes no room of its own.
class HoverUnderline extends StatelessWidget {
  const HoverUnderline({
    required this.drawn,
    required this.color,
    required this.child,
    super.key,
  });

  final double drawn;
  final Color color;
  final Widget child;

  @override
  Widget build(BuildContext context) => CustomPaint(
    foregroundPainter: _UnderlinePainter(drawn: drawn, color: color),
    child: child,
  );
}

class _UnderlinePainter extends CustomPainter {
  const _UnderlinePainter({required this.drawn, required this.color});

  static const double _thickness = 1.5;

  final double drawn;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    if (drawn <= 0) return;
    canvas.drawRect(
      Rect.fromLTWH(
        0,
        size.height - _thickness,
        size.width * drawn,
        _thickness,
      ),
      Paint()..color = color,
    );
  }

  @override
  bool shouldRepaint(_UnderlinePainter oldDelegate) =>
      oldDelegate.drawn != drawn || oldDelegate.color != color;
}
