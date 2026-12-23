import 'package:dgte_degrees/shared/widgets/content_width.dart';
import 'package:material_ui/material_ui.dart';

/// The heading over a part of a scrolling screen, with an optional [action] at its end.
class ListHeading extends StatelessWidget {
  const ListHeading(this.title, {this.action, super.key});

  final String title;
  final Widget? action;

  @override
  Widget build(BuildContext context) => ContentWidth(
    child: Padding(
      padding: const EdgeInsets.only(top: 8, bottom: 8),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 48),
        child: Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 12,
          children: [
            Semantics(
              header: true,
              child: Text(
                title,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
            ),
            ?action,
          ],
        ),
      ),
    ),
  );
}
