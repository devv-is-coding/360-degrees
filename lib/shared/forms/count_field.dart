import 'package:dgte_degrees/shared/forms/count_buttons.dart';
import 'package:material_ui/material_ui.dart';

/// A small whole number, such as how many adults, changed one at a time from [min] to [max].
/// Screen readers also hear what it counts [of], as several can share a label on one screen.
class CountField extends StatelessWidget {
  const CountField({
    required this.label,
    required this.of,
    required this.value,
    required this.max,
    required this.onChanged,
    this.min = 0,
    super.key,
  });

  final String label;
  final String of;
  final int value;
  final int min;
  final int max;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Row(
      children: [
        Expanded(child: Text(label, style: text.bodyLarge)),
        CountButtons(
          spoken: '$label, $of',
          value: value,
          min: min,
          max: max,
          onChanged: onChanged,
        ),
      ],
    );
  }
}
