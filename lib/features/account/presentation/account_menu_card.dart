import 'package:dgte_degrees/shared/widgets/content_width.dart';
import 'package:material_ui/material_ui.dart';

/// What can be opened from the account tab, line by line in one card.
class AccountMenuCard extends StatelessWidget {
  const AccountMenuCard(this.items, {super.key});

  final List<Widget> items;

  @override
  Widget build(BuildContext context) => ContentWidth(
    child: Card(
      child: Column(
        children: [
          for (final (i, item) in items.indexed) ...[
            if (i > 0) const Divider(),
            item,
          ],
        ],
      ),
    ),
  );
}
