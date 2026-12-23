import 'package:dgte_degrees/shared/widgets/content_width.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// One choice in [PillTabs].
@immutable
class PillTab<T> {
  const PillTab(this.value, this.icon, this.label);

  final T value;
  final IconData icon;
  final String label;
}

/// Pills that switch what a list shows, for a pinned header. One row that scrolls sideways when
/// the words are large, so it stays low enough to keep above the list. Its colour runs on
/// upwards behind the status bar, so nothing shows there while it is pinned.
class PillTabs<T> extends StatelessWidget {
  const PillTabs({
    required this.tabs,
    required this.selected,
    required this.onSelected,
    super.key,
  });

  final List<PillTab<T>> tabs;
  final T selected;
  final ValueChanged<T> onSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Positioned.fill(
          top: -MediaQuery.viewPaddingOf(context).top,
          child: AnnotatedRegion(
            value:
                theme.appBarTheme.systemOverlayStyle ??
                const SystemUiOverlayStyle(),
            child: ColoredBox(color: theme.scaffoldBackgroundColor),
          ),
        ),
        ContentWidth(
          padding: EdgeInsets.zero,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              spacing: 8,
              children: [
                for (final tab in tabs)
                  ChoiceChip(
                    avatar: Icon(
                      tab.icon,
                      size: 20,
                      color: tab.value == selected
                          ? scheme.onPrimary
                          : scheme.onSurfaceVariant,
                    ),
                    label: Text(tab.label),
                    selected: tab.value == selected,
                    onSelected: (_) => onSelected(tab.value),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
