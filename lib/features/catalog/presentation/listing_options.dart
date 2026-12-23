import 'package:dgte_degrees/features/catalog/data/listing.dart';
import 'package:dgte_degrees/features/catalog/data/option_availability.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_section.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_stock.dart';
import 'package:dgte_degrees/features/catalog/presentation/option_tile.dart';
import 'package:dgte_degrees/features/catalog/presentation/stay_button.dart';
import 'package:dgte_degrees/features/catalog/presentation/stock_progress.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// What can be booked on a [listing], with its price and what is left of it ([ListingStock]).
class ListingOptions extends ConsumerWidget {
  const ListingOptions({required this.listing, super.key});

  final Listing listing;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final stock = ListingStock.watch(ref, listing);
    return ListingSection(
      title: l10n.listingOptions,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (stock.hasLeft) Text(l10n.listingTourLeft),
          if (stock.counted && listing.has(OptionAvailability.nightly))
            StayButton(
              slug: listing.summary.slug,
              stay: stock.stay,
              label: l10n.listingCheckDates,
            ),
          StockProgress(stock: stock),
          for (final (i, option) in listing.options.indexed) ...[
            SizedBox(height: i == 0 ? 16 : 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: OptionTile(
                  option: option,
                  stock: stock.of(option.id),
                  nights: stock.stay?.nights,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
