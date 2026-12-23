import 'package:dgte_degrees/app/theme/app_component_themes.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

/// Minus, the [value] and plus in one box, one at a time from [min] to [max]. Screen readers hear what it
/// counts: [spoken].
class CountButtons extends StatelessWidget {
  const CountButtons({
    required this.spoken,
    required this.value,
    required this.max,
    required this.onChanged,
    this.min = 0,
    super.key,
  });

  final String spoken;
  final int value;
  final int min;
  final int max;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final style = IconButton.styleFrom(foregroundColor: scheme.primary);
    return Material(
      color: scheme.surfaceContainerHigh,
      borderRadius: BorderRadius.circular(appFieldRadius),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            onPressed: value > min ? () => onChanged(value - 1) : null,
            tooltip: l10n.bookFewer(spoken),
            icon: const Icon(Icons.remove),
            style: style,
          ),
          ConstrainedBox(
            constraints: const BoxConstraints(minWidth: 28),
            child: Semantics(
              liveRegion: true,
              label: '$spoken: $value',
              excludeSemantics: true,
              child: Text(
                '$value',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
          ),
          IconButton(
            onPressed: value < max ? () => onChanged(value + 1) : null,
            tooltip: l10n.bookMore(spoken),
            icon: const Icon(Icons.add),
            style: style,
          ),
        ],
      ),
    );
  }
}
