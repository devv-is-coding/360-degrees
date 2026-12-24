import 'package:dgte_degrees/app/theme/app_typography.dart';
import 'package:dgte_degrees/features/catalog/data/listing_summary.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_dates.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_photo.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_placeholder.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_rating_label.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_type_label.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/widgets/detail_line.dart';
import 'package:dgte_degrees/shared/widgets/photo_badge.dart';
import 'package:dgte_degrees/shared/widgets/photo_card.dart';
import 'package:dgte_degrees/shared/widgets/tag_pill.dart';
import 'package:material_ui/material_ui.dart';

/// One listing in the Explore list: its photo and rating, name, dates or summary, kind, and
/// cheapest price, whichever of them the agency has filled in.
class ListingCard extends StatelessWidget {
  const ListingCard({
    required this.listing,
    required this.onTap,
    this.action,
    super.key,
  });

  final ListingSummary listing;
  final VoidCallback onTap;

  /// Between the name and the line under it.
  static const double _gap = 4;

  /// A button in the card's corner, such as its heart.
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final text = theme.textTheme;
    final summary = listing.summary;
    final price = listing.fromPrice;
    final departs = listing.departsOn;
    final returns = listing.returnsOn;
    final isUnderAction = action != null && !PhotoCard.isStacked(context);
    return PhotoCard(
      onTap: onTap,
      action: action,
      photo: ListingPhoto(
        url: listing.imageUrl,
        placeholder: ListingPlaceholder(type: listing.type),
      ),
      badge: listing.rating.count == 0 || listing.rating.average == null
          ? null
          : PhotoBadge(
              child: ListingRatingLabel(
                rating: listing.rating,
                color: onPhoto,
                isShort: true,
              ),
            ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: EdgeInsetsDirectional.only(
              end: isUnderAction ? PhotoCard.actionRoom : 0,
            ),
            // Under a one-line name, the button would cover the words that follow.
            constraints: BoxConstraints(
              minHeight: isUnderAction ? PhotoCard.actionDepth - _gap : 0,
            ),
            child: Text(
              listing.name,
              style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (departs != null) ...[
            const SizedBox(height: _gap),
            DetailLine(
              icon: Icons.calendar_today_outlined,
              text: formatTripDates(
                departs,
                returns,
                Localizations.localeOf(context).toString(),
              ),
            ),
          ] else if (summary != null && summary.isNotEmpty) ...[
            const SizedBox(height: _gap),
            Text(
              summary,
              style: text.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
          const SizedBox(height: 8),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              TagPill(listingTypeLabel(l10n, listing.type)),
              if (departs != null && returns != null)
                TagPill(l10n.catalogDays(departs.daysUntil(returns) + 1)),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: price == null
                    ? const SizedBox.shrink()
                    : Text(
                        l10n.catalogFromPrice(price.formatted),
                        style: text.titleMedium?.copyWith(
                          color: scheme.primary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
              ),
              const SizedBox(width: 8),
              // The whole card is the button; this only shows where it leads.
              CircleAvatar(
                radius: 16,
                backgroundColor: scheme.primary,
                foregroundColor: scheme.onPrimary,
                child: const Icon(Icons.arrow_forward, size: 18),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
