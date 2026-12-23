import 'package:dgte_degrees/features/catalog/data/listing_type.dart';
import 'package:dgte_degrees/features/catalog/presentation/trip_colors.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/widgets/pill_tabs.dart';
import 'package:material_ui/material_ui.dart';

/// Which kind of listing Explore shows.
class ListingTypeChips extends StatelessWidget {
  const ListingTypeChips({
    required this.selected,
    required this.onSelected,
    super.key,
  });

  final ListingType? selected;
  final ValueChanged<ListingType?> onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return PillTabs(
      selected: selected,
      onSelected: onSelected,
      tabs: [
        PillTab(null, Icons.apps, l10n.catalogAll),
        for (final (type, label) in [
          (ListingType.tour, l10n.catalogTours),
          (ListingType.hotel, l10n.catalogHotels),
          (ListingType.visa, l10n.catalogVisas),
        ])
          PillTab(type, tripIcon(type), label),
      ],
    );
  }
}
