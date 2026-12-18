import 'package:dgte_degrees/features/landing/presentation/landing_palette.dart';
import 'package:material_ui/material_ui.dart';

/// The small spaced capitals above a heading, after a short rule (when [rule] is set), in
/// [color] (the palette's gold when null).
class Eyebrow extends StatelessWidget {
  const Eyebrow(this.text, {this.color, this.rule = true, super.key});

  final String text;
  final Color? color;
  final bool rule;

  @override
  Widget build(BuildContext context) {
    final color = this.color ?? LandingPalette.of(context).gold;
    final label = Text(
      text.toUpperCase(),
      style: Theme.of(context).textTheme.labelMedium?.copyWith(
        color: color,
        fontWeight: FontWeight.w600,
        letterSpacing: 2.2,
      ),
    );
    if (!rule) return label;
    return Row(
      children: [
        SizedBox(width: 32, child: Divider(color: color, height: 1)),
        const SizedBox(width: 12),
        Flexible(child: label),
      ],
    );
  }
}
