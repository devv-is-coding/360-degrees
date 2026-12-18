import 'package:dgte_degrees/features/catalog/data/listing_summary.dart';
import 'package:dgte_degrees/features/catalog/data/listing_type.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_dates.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';

/// What a listing of [type] is called on a card, e.g. "Hotel stay".
String listingTypeLabel(AppLocalizations l10n, ListingType type) =>
    switch (type) {
      ListingType.tour => l10n.listingTypeTour,
      ListingType.hotel => l10n.listingTypeHotel,
      ListingType.visa => l10n.listingTypeVisa,
      ListingType.unknown => l10n.listingTypeOther,
    };

/// A listing's kind, and its dates when it has them, e.g. "Tour · 10–15 Mar 2027".
String listingKindAndDates(
  AppLocalizations l10n,
  ListingSummary listing,
  String locale,
) {
  final kind = listingTypeLabel(l10n, listing.type);
  final departs = listing.departsOn;
  if (departs == null) return kind;
  return '$kind · ${formatTripDates(departs, listing.returnsOn, locale)}';
}
