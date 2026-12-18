import 'package:dgte_degrees/features/catalog/data/itinerary_stop.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_dates.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_section.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

/// A tour's [stops] in order, with the days spent at each.
class ListingItinerary extends StatelessWidget {
  const ListingItinerary({required this.stops, super.key});

  final List<ItineraryStop> stops;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toString();
    return ListingSection(
      title: l10n.listingItinerary,
      child: Column(
        children: [
          for (final (i, stop) in stops.indexed)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 14,
                    backgroundColor: theme.colorScheme.secondaryContainer,
                    foregroundColor: theme.colorScheme.onSecondaryContainer,
                    child: Text(
                      '${i + 1}',
                      style: theme.textTheme.labelMedium,
                      textScaler: TextScaler.noScaling,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(switch (stop.countryCode) {
                          final country? => l10n.listingStop(
                            stop.location,
                            country,
                          ),
                          null => stop.location,
                        }, style: theme.textTheme.titleSmall),
                        if (stop.startsOn case final starts?)
                          Text(formatTripDates(starts, stop.endsOn, locale)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
