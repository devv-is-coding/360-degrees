import 'package:dgte_degrees/app/router/app_route.dart';
import 'package:dgte_degrees/core/app_config/app_config_provider.dart';
import 'package:dgte_degrees/features/catalog/data/destination.dart';
import 'package:dgte_degrees/features/catalog/data/destinations_provider.dart';
import 'package:dgte_degrees/features/catalog/data/featured_photos.dart';
import 'package:dgte_degrees/features/catalog/data/listing_query.dart';
import 'package:dgte_degrees/features/catalog/data/listing_summary.dart';
import 'package:dgte_degrees/features/catalog/data/listing_type.dart';
import 'package:dgte_degrees/features/catalog/presentation/destinations.dart';
import 'package:dgte_degrees/features/catalog/presentation/explore_hero.dart';
import 'package:dgte_degrees/features/catalog/presentation/explore_query.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_card.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_filters_sheet.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_sort_button.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_type_chips.dart';
import 'package:dgte_degrees/features/catalog/presentation/listings_controller.dart';
import 'package:dgte_degrees/features/catalog/presentation/loved_listings.dart';
import 'package:dgte_degrees/features/wishlist/presentation/save_button.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/paging/paged_feed_view.dart';
import 'package:dgte_degrees/shared/widgets/list_heading.dart';
import 'package:dgte_degrees/shared/widgets/message_view.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// The Explore tab: the agency's listings, by type, sorted and filtered, loading more as the
/// customer scrolls. Guests may browse.
class ExploreScreen extends ConsumerStatefulWidget {
  const ExploreScreen({super.key});

  @override
  ConsumerState<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends ConsumerState<ExploreScreen> {
  /// The featured photos of the first trips that arrived. They stay while the list under them
  /// changes.
  List<Uri> _photos = const [];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final query = ref.watch(exploreQueryProvider);
    final feed = ref.watch(listingsControllerProvider(query));
    final show = ref.read(exploreQueryProvider.notifier).show;
    final listings = feed.value?.items ?? const <ListingSummary>[];
    if (_photos.isEmpty) {
      _photos = featuredPhotos(listings);
    }
    // Among what was asked for, the best rated would only repeat the list.
    final loved = query == ExploreQuery.start
        ? LovedListings.pick(listings)
        : const <ListingSummary>[];
    // Only tours stop at places, and words are looked for in place names already.
    final places = query.coversTours && query.search == null
        ? ref.watch(destinationsProvider).value ?? const <Destination>[]
        : const <Destination>[];
    final statusBar = MediaQuery.paddingOf(context).top;
    void open(ListingSummary listing) =>
        context.go(AppRoute.listingPath(listing.slug));

    Future<void> filter() async {
      final currency = ref.read(appConfigProvider).value?.currency;
      final changed = await showListingFilters(
        context,
        query: query,
        currency: currency ?? 'PHP',
      );
      if (changed != null) show(changed);
    }

    return Scaffold(
      // The photo runs on behind the status bar; everything else keeps clear of it.
      body: Padding(
        padding: EdgeInsets.only(top: statusBar),
        child: PagedFeedView(
          // Under a read-only agency's notice there is nothing to draw behind.
          clip: statusBar > 0 ? Clip.none : Clip.hardEdge,
          feed: feed,
          onRefresh: () {
            ref
              ..invalidate(destinationsProvider)
              ..invalidate(listingsControllerProvider(query));
            return ref.read(listingsControllerProvider(query).future);
          },
          onRetry: () => ref.invalidate(listingsControllerProvider(query)),
          onLoadMore: () =>
              ref.read(listingsControllerProvider(query).notifier).loadMore(),
          // A new query starts at the top of its own list.
          listKey: ValueKey(query),
          headers: [
            SliverToBoxAdapter(
              child: ExploreHero(
                photos: _photos,
                query: query,
                statusBar: statusBar,
                onSearch: (words) => show(query.copyWith(search: words)),
                onFilter: filter,
              ),
            ),
            PinnedHeaderSliver(
              child: ListingTypeChips(
                selected: query.type,
                onSelected: (type) => show(query.withType(type)),
              ),
            ),
            if (places.isNotEmpty)
              SliverToBoxAdapter(
                child: Destinations(
                  destinations: places,
                  selected: query.locality,
                  onSelected: (place) => show(query.withPlace(place)),
                ),
              ),
            if (loved.isNotEmpty)
              SliverToBoxAdapter(
                child: LovedListings(listings: loved, onTap: open),
              ),
            SliverToBoxAdapter(
              child: ListHeading(
                switch (query.type) {
                  _ when query.locality != null => l10n.exploreTripsTo(
                    query.locality!,
                  ),
                  ListingType.tour => l10n.catalogTours,
                  ListingType.hotel => l10n.catalogHotels,
                  ListingType.visa => l10n.catalogVisas,
                  ListingType.unknown || null => l10n.exploreAll,
                },
                action: ListingSortButton(
                  query: query,
                  onSelected: (sort) => show(query.copyWith(sort: sort)),
                ),
              ),
            ),
          ],
          itemBuilder: (listing) => ListingCard(
            listing: listing,
            onTap: () => open(listing),
            action: SaveButton(listing: listing),
          ),
          empty: query.filterCount > 0 || query.search != null
              ? MessageView(
                  icon: Icons.search_off,
                  message: switch (query.search) {
                    final words? when query.filterCount == 0 =>
                      l10n.exploreNothingFound(words),
                    _ => l10n.catalogNoMatch,
                  },
                  actionLabel: query.filterCount == 0
                      ? l10n.exploreSearchClear
                      : l10n.catalogClearFilters,
                  onAction: () =>
                      show(ListingQuery(type: query.type, sort: query.sort)),
                )
              : MessageView(
                  icon: Icons.luggage_outlined,
                  message: l10n.catalogEmpty,
                ),
        ),
      ),
    );
  }
}
