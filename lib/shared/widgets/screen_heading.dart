import 'package:dgte_degrees/shared/widgets/large_heading.dart';
import 'package:material_ui/material_ui.dart';

/// The big heading at the top of a screen, with an optional [intro] under it.
class ScreenHeading extends StatelessWidget {
  const ScreenHeading(this.title, {this.intro, super.key});

  final String title;
  final String? intro;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final intro = this.intro;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Semantics(
          header: true,
          child: LargeHeading(
            child: Text(title, style: theme.textTheme.displaySmall),
          ),
        ),
        if (intro != null) ...[
          const SizedBox(height: 6),
          Text(
            intro,
            style: theme.textTheme.bodyLarge?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ],
    );
  }
}
