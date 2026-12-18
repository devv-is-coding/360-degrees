import 'package:dgte_degrees/features/catalog/data/listing_query.dart';
import 'package:dgte_degrees/features/catalog/data/listing_sort.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

/// Opens the orders the list can have, the current one ticked. Leaving soonest shows only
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
    return PopupMenuButton<ListingSort>(
      tooltip: l10n.catalogSort,
      icon: const Icon(Icons.swap_vert),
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
