import 'package:dgte_degrees/app/theme/app_component_themes.dart';
import 'package:dgte_degrees/features/catalog/data/listing_summary.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_photo.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_placeholder.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_type_label.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/widgets/large_heading.dart';
import 'package:material_ui/material_ui.dart';

/// The [listing] being booked, at the top of its booking form: a small photo, its name, kind
/// and dates.
class ListingRow extends StatelessWidget {
  const ListingRow({required this.listing, super.key});

  final ListingSummary listing;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(appFieldRadius),
          child: SizedBox.square(
            dimension: 84,
            child: ListingPhoto(
              url: listing.imageUrl,
              placeholder: ListingPlaceholder(type: listing.type),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Semantics(
                header: true,
                child: LargeHeading(
                  child: Text(
                    listing.name,
                    style: theme.textTheme.headlineSmall,
                  ),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                listingKindAndDates(
                  AppLocalizations.of(context),
                  listing,
                  Localizations.localeOf(context).toString(),
                ),
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
