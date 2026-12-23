import 'package:material_ui/material_ui.dart';

/// Holds back the phone's text size setting for a big heading: it is large already, and at
/// twice its size a single long word no longer fits across a small phone. Other text always
/// follows the setting in full.
class LargeHeading extends StatelessWidget {
  const LargeHeading({required this.child, super.key});

  static const double maxScale = 1.4;

  final Widget child;

  @override
  Widget build(BuildContext context) =>
      MediaQuery.withClampedTextScaling(maxScaleFactor: maxScale, child: child);
}
