import 'package:dgte_degrees/app/theme/app_palette.dart';
import 'package:material_ui/material_ui.dart';

/// A phone, tilted, with [screen] on its display: [screenSize] in its own pixels,
/// shrunk to fit.
class PhoneMockup extends StatelessWidget {
  const PhoneMockup({
    required this.screen,
    required this.screenSize,
    super.key,
  });

  static const double _height = 540;
  static const double _bezel = 11;
  static const double _corner = 44;
  static const double _tilt = 0.21;

  final Widget screen;
  final Size screenSize;

  @override
  Widget build(BuildContext context) {
    const displayHeight = _height - 2 * _bezel;
    final displayWidth = displayHeight * screenSize.aspectRatio;
    // On its own layer: what moves on the display then draws nothing around the phone again.
    return RepaintBoundary(
      child: Transform.rotate(
        angle: _tilt,
        child: Container(
          width: displayWidth + 2 * _bezel,
          height: _height,
          padding: const EdgeInsets.all(_bezel),
          decoration: BoxDecoration(
            color: AppPalette.of(context).ink,
            borderRadius: BorderRadius.circular(_corner),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.28),
                blurRadius: 50,
                offset: const Offset(10, 30),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(_corner - _bezel),
            child: Stack(
              alignment: Alignment.topCenter,
              children: [
                // A hair larger than the display: with both edges in one place, what is behind a
                // photo would show through as a thin line.
                Transform.scale(scale: 1.01, child: FittedBox(child: screen)),
                // The camera.
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const SizedBox.square(dimension: 9),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
