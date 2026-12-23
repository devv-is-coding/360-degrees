import 'package:dgte_degrees/features/catalog/data/listing_query.dart';
import 'package:dgte_degrees/features/catalog/data/listing_sort.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

/// The order the list is in; opens the others it can have, the current one ticked. Leaving soonest shows only
/// where there are tours.
class ListingSortButton extends StatelessWidget {
  const ListingSortButton({
    required this.query,
    required this.onSelected,
    super.key,
  });

  final ListingQuery query;
  final ValueChanged<ListingSort> onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final color = theme.colorScheme.primary;
    return PopupMenuButton<ListingSort>(
      tooltip: l10n.catalogSort,
      onSelected: onSelected,
      itemBuilder: (context) => [
        for (final sort in ListingSort.values)
          if (sort != ListingSort.departure || query.coversTours)
            CheckedPopupMenuItem(
              value: sort,
              checked: sort == query.sort,
              child: Text(_label(sort, l10n)),
            ),
      ],
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 48),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(
              child: Text(
                _label(query.sort, l10n),
                style: theme.textTheme.labelLarge?.copyWith(color: color),
              ),
            ),
            const SizedBox(width: 4),
            Icon(
              Icons.swap_vert,
              size: 20,
              color: color,
              applyTextScaling: true,
            ),
          ],
        ),
      ),
    );
  }

  static String _label(ListingSort sort, AppLocalizations l10n) =>
      switch (sort) {
        ListingSort.newest => l10n.catalogSortNewest,
        ListingSort.priceLow => l10n.catalogSortPriceLow,
        ListingSort.priceHigh => l10n.catalogSortPriceHigh,
        ListingSort.rating => l10n.catalogSortRating,
        ListingSort.name => l10n.catalogSortName,
        ListingSort.departure => l10n.catalogSortDeparture,
      };
}
