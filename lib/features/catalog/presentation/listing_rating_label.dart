import 'package:dgte_degrees/features/catalog/data/listing_rating.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

/// A listing's average rating and how many reviewed it, with a star; nothing until someone
/// has.
class ListingRatingLabel extends StatelessWidget {
  const ListingRatingLabel({
    required this.rating,
    this.color,
    this.isShort = false,
    super.key,
  });

  final ListingRating rating;

  /// Of the star and the words; the theme's own when null.
  final Color? color;

  /// Without how many reviewed it, where room is tight. Screen readers hear that anyway.
  final bool isShort;

  @override
  Widget build(BuildContext context) {
    final average = rating.average;
    if (average == null || rating.count == 0) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final shown = average.toStringAsFixed(1);
    return Semantics(
      label: l10n.catalogRatingLabel(shown, rating.count),
      excludeSemantics: true,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.star,
            size: 18,
            color: color ?? theme.colorScheme.primary,
            applyTextScaling: true,
          ),
          const SizedBox(width: 4),
          Flexible(
            child: Text(
              isShort ? shown : l10n.catalogRating(shown, rating.count),
              style: theme.textTheme.bodyMedium?.copyWith(color: color),
            ),
          ),
        ],
      ),
    );
  }
}
