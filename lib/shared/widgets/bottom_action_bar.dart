import 'package:dgte_degrees/shared/widgets/content_width.dart';
import 'package:material_ui/material_ui.dart';

/// The bar at the bottom of a screen that keeps its main [action] in view, as wide as the
/// screen, under its [info], such as a total. Goes in a [Scaffold]'s `bottomNavigationBar`.
class BottomActionBar extends StatelessWidget {
  const BottomActionBar({
    required this.action,
    this.info,
    this.above,
    super.key,
  });

  final Widget action;
  final Widget? info;

  /// Shown over both, such as why the action failed.
  final Widget? above;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLow,
        border: Border(top: BorderSide(color: scheme.outlineVariant)),
      ),
      child: SafeArea(
        top: false,
        child: ConstrainedBox(
          // Large text must not push the screen itself away.
          constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(context).height / 2,
          ),
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: ContentWidth(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ?above,
                  if (info case final info?) ...[
                    info,
                    const SizedBox(height: 12),
                  ],
                  action,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
