import 'package:dgte_degrees/features/catalog/data/listing.dart';
import 'package:dgte_degrees/features/catalog/data/listing_profile.dart';
import 'package:dgte_degrees/features/catalog/presentation/icon_line.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_dates.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

/// What the customer checks first: a tour's dates and meeting point, a hotel's check-in, how
/// long a visa takes. Only the facts the agency has filled in.
class ListingFacts extends StatelessWidget {
  const ListingFacts({required this.listing, super.key});

  final Listing listing;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toString();
    final departs = listing.summary.departsOn;
    final facts = <(IconData, String)>[
      if (departs != null)
        (
          Icons.calendar_today_outlined,
          formatTripDates(departs, listing.summary.returnsOn, locale),
        ),
      ...switch (listing.profile) {
        final TourProfile tour => _tour(l10n, tour),
        final HotelProfile hotel => _hotel(l10n, hotel, locale),
        final VisaProfile visa => _visa(l10n, visa),
        null => const <(IconData, String)>[],
      },
    ];
    if (facts.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Column(
        children: [
          for (final (icon, text) in facts) IconLine(icon: icon, text: text),
        ],
      ),
    );
  }

  static List<(IconData, String)> _tour(
    AppLocalizations l10n,
    TourProfile tour,
  ) => [
    if (tour.meetingPoint case final place?)
      (Icons.place_outlined, l10n.listingMeetAt(place)),
    if (tour.maxAdults case final adults?)
      (
        Icons.group_outlined,
        switch (tour.maxKids) {
          null || 0 => l10n.listingAdults(adults),
          final kids => l10n.listingAdultsAndKids(adults, kids),
        },
      ),
    if (tour.baggageAllowanceKg case final kg?)
      (Icons.luggage_outlined, l10n.listingBaggage(kg)),
  ];

  static List<(IconData, String)> _hotel(
    AppLocalizations l10n,
    HotelProfile hotel,
    String locale,
  ) => [
    if (formatClockTime(hotel.checkInTime, locale) case final time?)
      (Icons.login, l10n.listingCheckIn(time)),
    if (formatClockTime(hotel.checkOutTime, locale) case final time?)
      (Icons.logout, l10n.listingCheckOut(time)),
    if (hotel.maxAdults case final adults?)
      (Icons.group_outlined, l10n.listingAdults(adults)),
  ];

  static List<(IconData, String)> _visa(
    AppLocalizations l10n,
    VisaProfile visa,
  ) {
    final min = visa.processingDaysMin;
    final max = visa.processingDaysMax;
    final days = max ?? min;
    return [
      if (min != null && max != null && min != max)
        (Icons.schedule, l10n.listingProcessingRange(min, max))
      else if (days != null)
        (Icons.schedule, l10n.listingProcessing(days)),
      if (visa.validityDays case final valid?)
        (Icons.event_available_outlined, l10n.listingValidity(valid)),
    ];
  }
}
