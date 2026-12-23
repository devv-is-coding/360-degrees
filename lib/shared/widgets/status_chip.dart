import 'package:dgte_degrees/app/theme/app_palette.dart';
import 'package:dgte_degrees/app/theme/readable_color.dart';
import 'package:dgte_degrees/shared/widgets/status_tone.dart';
import 'package:material_ui/material_ui.dart';

/// A short status on a tinted pill, such as "Pending" or "This device". Not a button.
class StatusChip extends StatelessWidget {
  const StatusChip(this.label, {this.tone = StatusTone.neutral, super.key});

  final String label;
  final StatusTone tone;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final palette = AppPalette.of(context);
    final color = switch (tone) {
      StatusTone.neutral => palette.ink,
      StatusTone.positive => palette.teal,
      StatusTone.warning => palette.mustard,
      StatusTone.negative => theme.colorScheme.error,
    };
    // Opaque, so it costs nothing to blend and its contrast is known.
    final background = Color.alphaBlend(
      color.withValues(alpha: 0.14),
      palette.paper,
    );
    return DecoratedBox(
      decoration: BoxDecoration(
        color: background,
        borderRadius: const BorderRadius.all(Radius.circular(999)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        child: Text(
          label,
          style: theme.textTheme.labelMedium?.copyWith(
            color: readableOn(color, [background]),
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
