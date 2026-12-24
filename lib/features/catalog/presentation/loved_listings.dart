import 'package:dgte_degrees/app/theme/app_component_themes.dart';
import 'package:dgte_degrees/app/theme/app_palette.dart';
import 'package:dgte_degrees/app/theme/app_typography.dart';
import 'package:dgte_degrees/features/catalog/data/listing_summary.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_photo.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_placeholder.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_rating_label.dart';
import 'package:dgte_degrees/features/wishlist/presentation/save_button.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/widgets/large_heading.dart';
import 'package:dgte_degrees/shared/widgets/list_heading.dart';
import 'package:material_ui/material_ui.dart';

/// The listings customers rated 4 or more, best first, as photos in a row to swipe through.
class LovedListings extends StatelessWidget {
  const LovedListings({required this.listings, required this.onTap, super.key});

  final List<ListingSummary> listings;
  final ValueChanged<ListingSummary> onTap;

  /// Fewer would only be the list below again.
  static const int _fewest = 3;

  /// Those of [listings] to show here; none when they are too few.
  static List<ListingSummary> pick(List<ListingSummary> listings) {
    final loved = [
      for (final listing in listings)
        if (listing.rating.count > 0 && (listing.rating.average ?? 0) >= 4)
          listing,
    ]..sort((a, b) => b.rating.average!.compareTo(a.rating.average!));
    return loved.length < _fewest ? const [] : loved;
  }

  @override
  Widget build(BuildContext context) {
    final scale = MediaQuery.textScalerOf(context)
        .clamp(maxScaleFactor: LargeHeading.maxScale)
        .scale(1);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ListHeading(AppLocalizations.of(context).exploreLoved),
        SizedBox(
          height: 180 * scale,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: listings.length,
            separatorBuilder: (context, _) => const SizedBox(width: 12),
            itemBuilder: (context, index) => AspectRatio(
              aspectRatio: 5 / 6,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  _Photo(
                    listing: listings[index],
                    onTap: () => onTap(listings[index]),
                  ),
                  PositionedDirectional(
                    top: 4,
                    end: 4,
                    child: SaveButton(listing: listings[index]),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
      ],
    );
  }
}

class _Photo extends StatelessWidget {
  const _Photo({required this.listing, required this.onTap});

  final ListingSummary listing;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final navy = AppPalette.dark.paper;
    return MergeSemantics(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(appCardRadius),
        child: Stack(
          fit: StackFit.expand,
          children: [
            ListingPhoto(
              url: listing.imageUrl,
              placeholder: ListingPlaceholder(type: listing.type),
            ),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: const [0.2, 0.6, 1],
                  colors: [
                    navy.withValues(alpha: 0),
                    navy.withValues(alpha: 0.65),
                    navy.withValues(alpha: 0.9),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: LargeHeading(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      listing.name,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: onPhoto,
                        fontWeight: FontWeight.w700,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    ListingRatingLabel(rating: listing.rating, color: onPhoto),
                  ],
                ),
              ),
            ),
            Material(
              type: MaterialType.transparency,
              child: InkWell(onTap: onTap),
            ),
          ],
        ),
      ),
    );
  }
}
