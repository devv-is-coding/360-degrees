import 'package:dgte_degrees/core/money/money.dart';
import 'package:material_ui/material_ui.dart';

/// A label with its amount at the end of the line, or below it when the text is large.
class AmountRow extends StatelessWidget {
  const AmountRow({
    required this.label,
    required this.amount,
    this.style,
    super.key,
  });

  final String label;
  final Money amount;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final style = this.style ?? Theme.of(context).textTheme.bodyLarge;
    return MergeSemantics(
      child: SizedBox(
        width: double.infinity,
        child: Wrap(
          alignment: WrapAlignment.spaceBetween,
          spacing: 16,
          children: [
            Text(label, style: style),
            Text(amount.formatted, style: style),
          ],
        ),
      ),
    );
  }
}
