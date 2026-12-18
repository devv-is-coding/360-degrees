import 'package:dgte_degrees/features/landing/presentation/landing_layout.dart';
import 'package:material_ui/material_ui.dart';

/// One full-width band of the landing page: [color] edge to edge, its [child] centred and at
/// most [LandingLayout.maxContentWidth] wide.
class LandingSection extends StatelessWidget {
  const LandingSection({
    required this.color,
    required this.child,
    this.top,
    this.bottom,
    super.key,
  });

  final Color color;
  final Widget child;

  /// Space above and below the content; the section padding when null.
  final double? top;
  final double? bottom;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final padding = LandingLayout.sectionPadding(width);
    return ColoredBox(
      color: color,
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          LandingLayout.gutter(width),
          top ?? padding,
          LandingLayout.gutter(width),
          bottom ?? padding,
        ),
        // The content takes the full content width (not just what it needs), so every
        // section's left edge lines up.
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: LandingLayout.maxContentWidth,
            ),
            child: SizedBox(width: double.infinity, child: child),
          ),
        ),
      ),
    );
  }
}
