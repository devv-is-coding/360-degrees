import 'package:dgte_degrees/app/theme/app_palette.dart';
import 'package:dgte_degrees/app/theme/app_typography.dart';
import 'package:material_ui/material_ui.dart';

/// Something short that lies over a photo or a colour, on its own dark pill so it always reads.
class PhotoBadge extends StatelessWidget {
  const PhotoBadge({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: ShapeDecoration(
      color: AppPalette.light.ink.withValues(alpha: 0.85),
      shape: const StadiumBorder(),
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      child: DefaultTextStyle.merge(
        style: Theme.of(context).textTheme.labelMedium
            ?.copyWith(color: onPhoto),
        child: child,
      ),
    ),
  );
}
