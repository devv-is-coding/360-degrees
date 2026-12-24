import 'package:dgte_degrees/core/app_config/app_config_provider.dart';
import 'package:dgte_degrees/core/app_config/feature.dart';
import 'package:dgte_degrees/core/time/today_provider.dart';
import 'package:dgte_degrees/features/catalog/data/listing.dart';
import 'package:dgte_degrees/features/catalog/data/listing_type.dart';
import 'package:dgte_degrees/features/catalog/data/option_availability.dart';
import 'package:dgte_degrees/features/catalog/data/option_stock.dart';
import 'package:dgte_degrees/features/catalog/presentation/availability_provider.dart';
import 'package:dgte_degrees/features/catalog/presentation/picked_stay.dart';
import 'package:dgte_degrees/features/catalog/presentation/stay.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// What is left of a listing's options, as far as it is known: seats on a tour straight away,
/// rooms once the customer has picked their nights, and nothing when the agency's plan has no
/// `inventory`. Nor of a package on a stay or a visa: the API counts all its days together
/// (docs/API.md, *Bookings*, *Dates*), which says nothing of the day the customer wants.
@immutable
class ListingStock {
  const ListingStock._({
    required this.stay,
    required this.hasLeft,
    required this.counted,
    this._uncountable = const {},
    this.answer,
    this.refresh,
  });

  /// Follows the stock of [listing] for the nights picked for it.
  factory ListingStock.watch(WidgetRef ref, Listing listing) {
    final today = ref.watch(todayProvider);
    final picked = ref.watch(pickedStayProvider(listing.summary.slug));
    // Nights picked yesterday can have passed by now.
    final stay = picked == null || picked.from.isBefore(today) ? null : picked;
    final isTour = listing.summary.type == ListingType.tour;
    final hasSeats = isTour && listing.has(OptionAvailability.capacity);
    final departs = listing.summary.departsOn;
    final hasLeft = hasSeats && departs != null && departs.isBefore(today);
    final counted = ref.watch(hasFeatureProvider(Feature.inventory));
    // Seats do not depend on the nights asked for, but the API needs some.
    final range = !counted || hasLeft
        ? null
        : stay ?? (hasSeats ? Stay(today, today.addDays(1)) : null);
    if (range == null) {
      return ListingStock._(stay: stay, hasLeft: hasLeft, counted: counted);
    }
    final provider = availabilityProvider(
      listing.summary.slug,
      range.from,
      range.to,
    );
    return ListingStock._(
      stay: stay,
      hasLeft: hasLeft,
      counted: counted,
      uncountable: {
        if (!isTour)
          for (final option in listing.options)
            if (option.availability == OptionAvailability.capacity) option.id,
      },
      answer: ref.watch(provider),
      refresh: () => ref.invalidate(provider),
    );
  }

  /// The nights picked; null before that.
  final Stay? stay;

  /// Whether the listing is a tour that has departed.
  final bool hasLeft;

  /// Whether the plan counts stock at all.
  final bool counted;

  /// The packages whose count says nothing of one day.
  final Set<int> _uncountable;

  /// What the API says is left; null when it was not asked.
  final AsyncValue<List<OptionStock>>? answer;

  /// Counts again; null when there is nothing to count.
  final VoidCallback? refresh;

  /// What is left of the option [optionId]; null when it is not known.
  OptionStock? of(int optionId) => switch (answer) {
    _ when _uncountable.contains(optionId) => null,
    AsyncData(:final value, isLoading: false) =>
      value.where((stock) => stock.optionId == optionId).firstOrNull,
    _ => null,
  };
}
