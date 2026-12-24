import 'package:dgte_degrees/app/router/app_route.dart';
import 'package:dgte_degrees/core/app_config/feature.dart';
import 'package:dgte_degrees/features/bookings/data/booking.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/widgets/feature_gate.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Leads to the page of each listing in [booking]; nothing for those no longer on sale.
class BookedListings extends StatelessWidget {
  const BookedListings({required this.booking, super.key});

  final Booking booking;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final listings = {
      for (final line in booking.lines) ?line.listingSlug: line.listingName,
    };
    return FeatureGate(
      feature: Feature.catalog,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final MapEntry(key: slug, value: name) in listings.entries)
            TextButton.icon(
              onPressed: () =>
                  context.go(AppRoute.bookedTripPath(booking.reference, slug)),
              icon: const Icon(Icons.arrow_forward),
              iconAlignment: IconAlignment.end,
              label: Text(listings.length == 1 ? l10n.bookingSeeTrip : name),
            ),
        ],
      ),
    );
  }
}
