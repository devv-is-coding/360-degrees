import 'package:dgte_degrees/app/theme/app_palette.dart';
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
    this.action,
    super.key,
  });

  final ListingOption option;

  /// What is left of it; null when it is not counted, or not known yet.
  final OptionStock? stock;

  /// How long a stay the customer picked; null before they do.
  final int? nights;

  /// What can be done with it, at its end.
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final description = option.description;
    final price = option.price.formatted;
    final status = _status(l10n);
    final details = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(option.name, style: theme.textTheme.titleMedium),
        if (description != null && description.isNotEmpty) ...[
          const SizedBox(height: 2),
          Text(
            description,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
        const SizedBox(height: 4),
        Text(
          option.availability == OptionAvailability.nightly
              ? l10n.listingPerNight(price)
              : price,
          style: theme.textTheme.titleMedium?.copyWith(
            color: theme.colorScheme.primary,
            fontWeight: FontWeight.w700,
          ),
        ),
        if (status != null)
          Text(
            status,
            style: theme.textTheme.labelLarge?.copyWith(
              color: stock?.left == 0
                  ? theme.colorScheme.error
                  : AppPalette.of(context).gold,
            ),
          ),
      ],
    );
    final action = this.action;
    if (action == null) return details;
    // Large text needs the whole width for the words.
    if (MediaQuery.textScalerOf(context).scale(1) > 1.3) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [details, const SizedBox(height: 12), action],
      );
    }
    return Row(
      children: [
        Expanded(child: details),
        const SizedBox(width: 12),
        action,
      ],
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
