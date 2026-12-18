import 'package:dgte_degrees/features/landing/presentation/landing_theme.dart';
import 'package:material_ui/material_ui.dart';

/// A heading in two typefaces: [title] in the text font, then [accent] on the next line in
/// the accent font and the brand colour ([accentColor]), as in "See the world / your way.".
/// One piece of text, so it reads as one heading.
class SplitHeading extends StatelessWidget {
  const SplitHeading({
    required this.title,
    required this.accent,
    required this.style,
    this.color,
    this.accentColor,
    super.key,
  });

  final String title;
  final String accent;
  final TextStyle? style;

  /// The title's colour; the style's when null.
  final Color? color;

  /// The accent's colour; the theme's primary colour when null.
  final Color? accentColor;

  @override
  Widget build(BuildContext context) {
    final base = style?.copyWith(color: color);
    return Semantics(
      header: true,
      child: Text.rich(
        TextSpan(
          children: [
            TextSpan(text: '$title\n', style: base),
            TextSpan(
              text: accent,
              style: landingAccent(base)?.copyWith(
                color: accentColor ?? Theme.of(context).colorScheme.primary,
                fontSize: (base?.fontSize ?? 40) * 1.04,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
