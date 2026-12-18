import 'package:dgte_degrees/features/catalog/data/listing_option.dart';
import 'package:dgte_degrees/features/catalog/data/option_availability.dart';
import 'package:dgte_degrees/features/catalog/data/option_stock.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

/// One thing to book, its price, and what is left of it when that is known.
class OptionTile extends StatelessWidget {
  const OptionTile({
    required this.option,
    required this.stock,
    required this.nights,
    super.key,
  });

  final ListingOption option;

  /// What is left of it; null when it is not counted, or not known yet.
  final OptionStock? stock;

  /// How long a stay the customer picked; null before they do.
  final int? nights;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final description = option.description;
    final price = option.price.formatted;
    final status = _status(l10n);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(option.name, style: theme.textTheme.titleMedium),
          if (description != null && description.isNotEmpty) Text(description),
          const SizedBox(height: 4),
          Wrap(
            spacing: 16,
            runSpacing: 4,
            children: [
              Text(
                option.availability == OptionAvailability.nightly
                    ? l10n.listingPerNight(price)
                    : price,
              ),
              if (status != null)
                Text(
                  status,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  String? _status(AppLocalizations l10n) {
    final left = stock?.left;
    switch (option.availability) {
      case OptionAvailability.capacity:
        return left == null ? null : l10n.listingSeatsLeft(left);
      case OptionAvailability.nightly:
        return _stayLimit(l10n) ??
            (left == null ? null : l10n.listingRoomsLeft(left));
      case OptionAvailability.unlimited:
      case OptionAvailability.unknown:
        return null;
    }
  }

  /// How long a stay may be, when the one picked is too short or too long.
  String? _stayLimit(AppLocalizations l10n) {
    final nights = this.nights;
    final min = option.minNights;
    final max = option.maxNights;
    if (nights == null) return null;
    final fits =
        (min == null || nights >= min) && (max == null || nights <= max);
    if (fits) return null;
    return switch ((min, max)) {
      (final min?, final max?) => l10n.listingNightsBetween(min, max),
      (final min?, null) => l10n.listingNightsAtLeast(min),
      (null, final max?) => l10n.listingNightsAtMost(max),
      (null, null) => null,
    };
  }
}
