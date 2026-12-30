import 'package:dgte_degrees/features/landing/presentation/hover_motion.dart';
import 'package:material_ui/material_ui.dart';

/// A button that leads to the app: an [icon] beside a [name] with a small line [above] it, drawn
/// in [color] on [background] (on the section itself, outlined, when null).
///
/// Without [onPressed] its border is faded and only brightens; with it the button lifts.
class BadgeButton extends StatelessWidget {
  const BadgeButton({
    required this.icon,
    required this.above,
    required this.name,
    required this.color,
    required this.onPressed,
    this.background,
    super.key,
  });

  final IconData icon;
  final String above;
  final String name;
  final Color color;
  final Color? background;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final background = this.background;
    final leads = onPressed != null;
    final rest = background ?? (leads ? color : color.withValues(alpha: 0.45));
    final lit = leads ? color : color.withValues(alpha: 0.7);
    final content = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 26, color: color),
        const SizedBox(width: 12),
        Flexible(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(above, style: text.labelMedium?.copyWith(color: color)),
              Text(name, style: text.titleMedium?.copyWith(color: color)),
            ],
          ),
        ),
      ],
    );
    return HoverMotion(
      builder: (context, value, motion) {
        final side = BorderSide(
          color: Color.lerp(rest, lit, value)!,
          width: background == null ? 1.5 : 1,
        );
        return Transform.translate(
          offset: Offset(0, leads ? -3 * motion : 0),
          child: OutlinedButton(
            onPressed: onPressed,
            style: OutlinedButton.styleFrom(
              foregroundColor: color,
              disabledForegroundColor: color,
              backgroundColor: background,
              disabledBackgroundColor: background,
              minimumSize: const Size(48, 56),
              padding: const EdgeInsetsDirectional.fromSTEB(16, 10, 20, 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              animationDuration: Duration.zero,
            ).copyWith(side: WidgetStatePropertyAll(side)),
            child: content,
          ),
        );
      },
    );
  }
}
