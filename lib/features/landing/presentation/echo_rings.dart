import 'package:dgte_degrees/features/landing/presentation/echo_clock.dart';
import 'package:dgte_degrees/features/landing/presentation/echo_wave.dart';
import 'package:material_ui/material_ui.dart';

/// Thin rings that ripple out like an echo, in a square [size] wide: each wave is born at
/// [from] of the full width, spreads to the edge and fades, [waves] of them one after another,
/// each living one [period]. [offset] (0 to 1) shifts where the echo starts, so rings side by
/// side don't pulse together.
///
/// When the device asks for less motion, it draws one still ring at the edge instead.
class EchoRings extends StatefulWidget {
  const EchoRings({
    required this.size,
    required this.color,
    this.from = 0.5,
    this.waves = 3,
    this.period = const Duration(milliseconds: 4800),
    this.offset = 0,
    this.strokeWidth = 1,
    super.key,
  });

  final double size;
  final Color color;
  final double from;
  final int waves;
  final Duration period;
  final double offset;
  final double strokeWidth;

  @override
  State<EchoRings> createState() => _EchoRingsState();
}

class _EchoRingsState extends State<EchoRings> {
  /// How far into its period the echo is, 0 to 1.
  late final ValueNotifier<double> _echo = ValueNotifier(widget.offset);
  bool _following = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _follow(!MediaQuery.disableAnimationsOf(context));
  }

  /// Runs the echo, or stops it when the device asks for less motion.
  void _follow(bool follow) {
    if (follow == _following) return;
    _following = follow;
    if (follow) {
      EchoClock.shared.addListener(_step);
    } else {
      EchoClock.shared.removeListener(_step);
    }
  }

  void _step() {
    if (!_onScreen()) return;
    final periods =
        EchoClock.shared.elapsed.inMicroseconds / widget.period.inMicroseconds;
    _echo.value = (widget.offset + periods) % 1;
  }

  /// Whether any of the rings is in the window: out of sight they rest, at no cost.
  bool _onScreen() {
    final box = context.findRenderObject();
    if (box is! RenderBox || !box.hasSize) return false;
    final view = View.of(context);
    final window = Offset.zero & view.physicalSize / view.devicePixelRatio;
    return window.overlaps(box.localToGlobal(Offset.zero) & box.size);
  }

  @override
  void dispose() {
    _follow(false);
    _echo.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.disableAnimationsOf(context);
    // Its own layer, so each frame of the echo repaints only these rings.
    return IgnorePointer(
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size.square(widget.size),
          painter: _EchoPainter(
            echo: _echo,
            still: still,
            color: widget.color,
            from: widget.from,
            waves: widget.waves,
            strokeWidth: widget.strokeWidth,
          ),
        ),
      ),
    );
  }
}

class _EchoPainter extends CustomPainter {
  _EchoPainter({
    required this.echo,
    required this.still,
    required this.color,
    required this.from,
    required this.waves,
    required this.strokeWidth,
  }) : super(repaint: still ? null : echo);

  final ValueNotifier<double> echo;
  final bool still;
  final Color color;
  final double from;
  final int waves;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    // Drawn inside the square, as a border would be.
    final outer = size.shortestSide / 2 - strokeWidth / 2;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;
    if (still) {
      canvas.drawCircle(center, outer, paint..color = color);
      return;
    }
    final inner = size.shortestSide * from / 2;
    for (var i = 0; i < waves; i++) {
      final wave = EchoWave.at(echo.value + i / waves);
      if (wave.strength < 0.01) continue;
      canvas.drawCircle(
        center,
        inner + (outer - inner) * wave.spread,
        paint..color = color.withValues(alpha: color.a * wave.strength),
      );
    }
  }

  @override
  bool shouldRepaint(_EchoPainter oldDelegate) =>
      oldDelegate.echo != echo ||
      oldDelegate.still != still ||
      oldDelegate.color != color ||
      oldDelegate.from != from ||
      oldDelegate.waves != waves ||
      oldDelegate.strokeWidth != strokeWidth;
}
