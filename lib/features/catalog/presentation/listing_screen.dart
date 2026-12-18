import 'package:dgte_degrees/features/catalog/data/listing.dart';
import 'package:dgte_degrees/features/catalog/data/media_type.dart';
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
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/widgets/async_value_view.dart';
import 'package:dgte_degrees/shared/widgets/content_width.dart';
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
      appBar: AppBar(),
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
    return ListView(
      padding: const EdgeInsets.only(bottom: 32),
      children: [
        ContentWidth(
          child: ListingGallery(photos: photos, fallback: summary.imageUrl),
        ),
        ContentWidth(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 16),
              Text(
                listingTypeLabel(l10n, summary.type),
                style: text.labelLarge?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 4),
              Semantics(
                header: true,
                child: Text(summary.name, style: text.headlineSmall),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 16,
                runSpacing: 4,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  if (price != null)
                    Text(
                      l10n.catalogFromPrice(price.formatted),
                      style: text.titleMedium,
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
              if (listing.options.isNotEmpty) ListingOptions(listing: listing),
              if (itinerary != null && itinerary.stops.isNotEmpty)
                ListingItinerary(stops: itinerary.stops),
              if (files.isNotEmpty) ListingFiles(files: files),
              if (listing.reviews.isNotEmpty)
                ListingReviews(reviews: listing.reviews),
            ],
          ),
        ),
      ],
    );
  }
}
