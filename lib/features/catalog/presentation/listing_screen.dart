import 'dart:math' as math;

import 'package:dgte_degrees/features/catalog/data/listing.dart';
import 'package:dgte_degrees/features/catalog/data/media_type.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_book_bar.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_facts.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_files.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_gallery.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_highlights.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_itinerary.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_options.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_provider.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_rating_label.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_reviews.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_section.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_type_label.dart';
import 'package:dgte_degrees/features/catalog/presentation/map_page_scroll_view.dart';
import 'package:dgte_degrees/features/wishlist/presentation/save_button.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/widgets/async_value_view.dart';
import 'package:dgte_degrees/shared/widgets/content_width.dart';
import 'package:dgte_degrees/shared/widgets/large_heading.dart';
import 'package:dgte_degrees/shared/widgets/tag_pill.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// One listing's page (docs/API.md, `GET listings/{slug}`). Anything the agency has not
/// filled in is left out.
class ListingScreen extends ConsumerWidget {
  const ListingScreen({required this.slug, super.key});

  final String slug;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final listing = ref.watch(listingProvider(slug));
    return Scaffold(
      // The page brings its own bar, over the photo.
      appBar: listing is AsyncData ? null : AppBar(),
      bottomNavigationBar: switch (listing) {
        AsyncData(:final value) => ListingBookBar(listing: value),
        _ => null,
      },
      body: AsyncValueView(
        value: listing,
        onRetry: () => ref.invalidate(listingProvider(slug)),
        data: (listing) => _ListingPage(listing: listing),
      ),
    );
  }
}

class _ListingPage extends StatelessWidget {
  const _ListingPage({required this.listing});

  final Listing listing;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final text = theme.textTheme;
    final summary = listing.summary;
    final price = summary.fromPrice;
    final description = listing.description ?? summary.summary;
    final photos = [
      for (final item in listing.media)
        if (item.type == MediaType.image) item,
    ];
    final files = [
      for (final item in listing.media)
        if (item.type == MediaType.video || item.type == MediaType.document)
          item,
    ];
    final itinerary = listing.itinerary;
    return SafeArea(
      bottom: false,
      child: MapPageScrollView(
        slivers: [
          SliverAppBar(
            // The page is below the status bar already.
            primary: false,
            pinned: true,
            expandedHeight: math.min(
              MediaQuery.sizeOf(context).width * 0.85,
              440,
            ),
            leadingWidth: 64,
            leading: Center(
              child: BackButton(
                style: IconButton.styleFrom(
                  backgroundColor: theme.colorScheme.surfaceContainerLow,
                ),
              ),
            ),
            actionsPadding: const EdgeInsetsDirectional.only(end: 12),
            actions: [SaveButton(listing: summary)],
            flexibleSpace: FlexibleSpaceBar(
              collapseMode: CollapseMode.pin,
              background: ClipPath(
                clipper: const _Curve(),
                child: ListingGallery(
                  photos: photos,
                  fallback: summary.imageUrl,
                  type: summary.type,
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: ContentWidth(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 24),
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: TagPill(listingTypeLabel(l10n, summary.type)),
                  ),
                  const SizedBox(height: 10),
                  Semantics(
                    header: true,
                    child: LargeHeading(
                      child: Text(summary.name, style: text.headlineLarge),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    spacing: 16,
                    runSpacing: 4,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      if (price != null)
                        Text(
                          l10n.catalogFromPrice(price.formatted),
                          style: text.headlineSmall?.copyWith(
                            color: theme.colorScheme.primary,
                          ),
                        ),
                      ListingRatingLabel(rating: summary.rating),
                    ],
                  ),
                  ListingFacts(listing: listing),
                  if (description != null && description.isNotEmpty)
                    ListingSection(
                      title: l10n.listingAbout,
                      child: Text(description, style: text.bodyLarge),
                    ),
                  ListingHighlights(profile: listing.profile),
                  if (listing.options.isNotEmpty)
                    ListingOptions(listing: listing),
                  if (itinerary != null && itinerary.stops.isNotEmpty)
                    ListingItinerary(itinerary: itinerary),
                  if (files.isNotEmpty) ListingFiles(files: files),
                  if (listing.reviews.isNotEmpty)
                    ListingReviews(reviews: listing.reviews),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
          const SliverSafeArea(top: false, sliver: SliverToBoxAdapter()),
        ],
      ),
    );
  }
}

/// A foot that bulges downwards, as wide as the photo it cuts.
class _Curve extends CustomClipper<Path> {
  const _Curve();

  static const double _depth = 36;

  @override
  Path getClip(Size size) => Path()
    ..lineTo(0, size.height - _depth)
    ..quadraticBezierTo(
      size.width / 2,
      size.height + _depth,
      size.width,
      size.height - _depth,
    )
    ..lineTo(size.width, 0)
    ..close();

  @override
  bool shouldReclip(_Curve oldClipper) => false;
}
