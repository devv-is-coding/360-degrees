import 'package:dgte_degrees/features/landing/presentation/landing_palette.dart';
import 'package:dgte_degrees/features/landing/presentation/landing_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Whether the mouse is over the button, or the keyboard is on it.
bool _lit(Set<WidgetState> states) =>
    states.contains(WidgetState.hovered) ||
    states.contains(WidgetState.focused);

/// The page's dark pill: navy, turning the agency's colour under the mouse. [elevation] is its
/// shadow at rest; it deepens on hover.
ButtonStyle landingPillStyle(
  BuildContext context, {
  Size minimumSize = const Size(48, 52),
  EdgeInsetsGeometry? padding,
  TextStyle? textStyle,
  double elevation = 0,
}) {
  final palette = LandingPalette.of(context);
  final scheme = Theme.of(context).colorScheme;
  return FilledButton.styleFrom(
    minimumSize: minimumSize,
    padding: padding,
    textStyle: textStyle,
    shadowColor: palette.ink.withValues(alpha: 0.35),
  ).copyWith(
    backgroundColor: WidgetStateProperty.resolveWith(
      (states) => _lit(states) ? scheme.primary : palette.ink,
    ),
    foregroundColor: WidgetStateProperty.resolveWith(
      (states) => _lit(states) ? scheme.onPrimary : landingOnPhoto,
    ),
    elevation: WidgetStateProperty.resolveWith(
      (states) => states.contains(WidgetState.pressed)
          ? elevation
          : _lit(states)
          ? elevation + 6
          : elevation,
    ),
  );
}

/// The page's outlined pill: navy on paper, filling with navy under the mouse.
ButtonStyle landingOutlineStyle(BuildContext context) {
  final palette = LandingPalette.of(context);
  return OutlinedButton.styleFrom(
    minimumSize: const Size(48, 52),
    side: BorderSide(color: palette.ink),
  ).copyWith(
    side: WidgetStatePropertyAll(BorderSide(color: palette.ink)),
    backgroundColor: WidgetStateProperty.resolveWith(
      (states) => _lit(states) ? palette.ink : palette.ink.withValues(alpha: 0),
    ),
    foregroundColor: WidgetStateProperty.resolveWith(
      (states) => _lit(states) ? landingOnPhoto : palette.ink,
    ),
  );
}
