import 'package:material_ui/material_ui.dart';

/// Laid over the top of a scrolling page that runs on behind the status bar, [height] high:
/// once the page moves, what passes behind the clock and battery is hidden, so they stay
/// readable. It starts [height] above the page's own top and ends with it.
class StatusBarShade extends StatelessWidget {
  const StatusBarShade({
    required this.height,
    required this.color,
    this.borderRadius = BorderRadius.zero,
    super.key,
  });

  final double height;
  final Color color;

  /// The corners of what it lies over.
  final BorderRadius borderRadius;

  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: CustomPaint(
      painter: _ShadePainter(
        position: Scrollable.of(context).position,
        height: height,
        color: color,
        borderRadius: borderRadius,
      ),
    ),
  );
}

/// Follows the [position] by painting again, without building anything.
class _ShadePainter extends CustomPainter {
  _ShadePainter({
    required this.position,
    required this.height,
    required this.color,
    required this.borderRadius,
  }) : super(repaint: position);

  final ScrollPosition position;
  final double height;
  final Color color;
  final BorderRadius borderRadius;

  @override
  void paint(Canvas canvas, Size size) {
    final scrolled = position.hasPixels ? position.pixels : 0.0;
    if (scrolled <= 0 || scrolled >= size.height) return;
    canvas
      ..save()
      ..clipRRect(borderRadius.toRRect(Offset.zero & size))
      ..drawRect(
        Rect.fromLTWH(0, scrolled, size.width, height),
        Paint()..color = color.withValues(alpha: (scrolled / 24).clamp(0, 1)),
      )
      ..restore();
  }

  @override
  bool shouldRepaint(_ShadePainter old) =>
      position != old.position ||
      height != old.height ||
      color != old.color ||
      borderRadius != old.borderRadius;
}
