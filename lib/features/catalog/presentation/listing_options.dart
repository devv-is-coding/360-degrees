import 'package:dgte_degrees/core/app_config/app_config_provider.dart';
import 'package:dgte_degrees/core/app_config/feature.dart';
import 'package:dgte_degrees/core/time/calendar_date.dart';
import 'package:dgte_degrees/core/time/today_provider.dart';
import 'package:dgte_degrees/features/catalog/data/catalog_repository.dart';
import 'package:dgte_degrees/features/catalog/data/listing.dart';
import 'package:dgte_degrees/features/catalog/data/option_availability.dart';
import 'package:dgte_degrees/features/catalog/presentation/availability_provider.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_dates.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_section.dart';
import 'package:dgte_degrees/features/catalog/presentation/option_tile.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// What can be booked on a [listing], with its price and, when the agency's plan has
/// `inventory`, what is left: seats on a tour straight away, rooms once the customer picks
/// their nights.
class ListingOptions extends ConsumerStatefulWidget {
  const ListingOptions({required this.listing, super.key});

  final Listing listing;

  @override
  ConsumerState<ListingOptions> createState() => _ListingOptionsState();
}

class _ListingOptionsState extends ConsumerState<ListingOptions> {
  /// The nights picked: the day of arrival and the day of leaving.
  (CalendarDate, CalendarDate)? _stay;

  bool _has(OptionAvailability kind) =>
      widget.listing.options.any((option) => option.availability == kind);

  Future<void> _pickStay() async {
    final today = ref.read(todayProvider);
    final first = localDay(today);
    final stay = _stay;
    final picked = await showDateRangePicker(
      context: context,
      currentDate: first,
      firstDate: first,
      lastDate: localDay(today.addDays(730)),
      initialDateRange: stay == null
          ? null
          : DateTimeRange(start: localDay(stay.$1), end: localDay(stay.$2)),
      // No more nights than the API checks at once.
      selectableDayPredicate: (day, start, end) {
        if (start == null || end != null) return true;
        return !CalendarDate.fromDateTime(day).isAfter(
          CalendarDate.fromDateTime(start)
              .addDays(CatalogRepository.maxAvailabilityNights),
        );
      },
    );
    if (picked == null || !mounted) return;
    final from = CalendarDate.fromDateTime(picked.start);
    final to = CalendarDate.fromDateTime(picked.end);
    // The same day twice means the one night that starts on it.
    setState(() => _stay = (from, to == from ? from.addDays(1) : to));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final listing = widget.listing;
    final counted = ref.watch(hasFeatureProvider(Feature.inventory));
    final today = ref.watch(todayProvider);
    final hasSeats = _has(OptionAvailability.capacity);
    final departs = listing.summary.departsOn;
    final hasLeft = hasSeats && departs != null && departs.isBefore(today);
    final stay = _stay;
    final nights = stay == null ? null : _nights(stay);
    // Seats do not depend on the nights asked for, but the API needs some.
    final range = !counted || hasLeft
        ? null
        : stay ?? (hasSeats ? (today, today.addDays(1)) : null);
    final provider = range == null
        ? null
        : availabilityProvider(listing.summary.slug, range.$1, range.$2);
    final stock = provider == null ? null : ref.watch(provider);
    final byOption = {
      if (stock case AsyncData(:final value, isLoading: false))
        for (final option in value) option.optionId: option,
    };
    return ListingSection(
      title: l10n.listingOptions,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (hasLeft) Text(l10n.listingTourLeft),
          if (counted && _has(OptionAvailability.nightly))
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: OutlinedButton.icon(
                onPressed: _pickStay,
                icon: const Icon(Icons.calendar_today_outlined),
                label: Text(
                  stay == null || nights == null
                      ? l10n.listingCheckDates
                      : l10n.listingStay(
                          formatTripDates(
                            stay.$1,
                            stay.$2,
                            Localizations.localeOf(context).toString(),
                          ),
                          nights,
                        ),
                ),
              ),
            ),
          if (provider != null && stock != null)
            if (stock.isLoading)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: LinearProgressIndicator(semanticsLabel: l10n.loading),
              )
            else if (stock.hasError)
              Wrap(
                spacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(l10n.listingAvailabilityFailed),
                  TextButton(
                    onPressed: () => ref.invalidate(provider),
                    child: Text(l10n.retry),
                  ),
                ],
              ),
          for (final option in listing.options)
            OptionTile(
              option: option,
              stock: byOption[option.id],
              nights: nights,
            ),
        ],
      ),
    );
  }

  static int _nights((CalendarDate, CalendarDate) stay) {
    final (from, to) = stay;
    return DateTime.utc(
      to.year,
      to.month,
      to.day,
    ).difference(DateTime.utc(from.year, from.month, from.day)).inDays;
  }
}
