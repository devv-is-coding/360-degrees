import 'package:dgte_degrees/app/router/app_route.dart';
import 'package:dgte_degrees/core/app_config/app_config_provider.dart';
import 'package:dgte_degrees/features/catalog/data/listing_type.dart';
import 'package:dgte_degrees/features/catalog/presentation/explore_query.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_card.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_feed.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_filters_sheet.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_sort_button.dart';
import 'package:dgte_degrees/features/catalog/presentation/listings_controller.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/widgets/async_value_view.dart';
import 'package:dgte_degrees/shared/widgets/content_width.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// The Explore tab: the agency's listings, by type, sorted and filtered, loading more as the
/// customer scrolls. Guests may browse.
class ExploreScreen extends ConsumerWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final query = ref.watch(exploreQueryProvider);
    final feed = ref.watch(listingsControllerProvider(query));
    final show = ref.read(exploreQueryProvider.notifier).show;

    Future<void> filter() async {
      final currency = ref.read(appConfigProvider).value?.currency;
      final changed = await showListingFilters(
        context,
        query: query,
        currency: currency ?? 'PHP',
      );
      if (changed != null) show(changed);
    }

    bool loadMoreNear(ScrollMetrics metrics, int depth) {
      final loaded = feed.value;
      // After a failure the customer decides when to try again.
      if (depth == 0 &&
          metrics.axis == Axis.vertical &&
          metrics.extentAfter < 600 &&
          loaded != null &&
          loaded.moreFailure == null) {
        ref.read(listingsControllerProvider(query).notifier).loadMore();
      }
      return false;
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.tabExplore),
        actions: [
          ListingSortButton(
            query: query,
            onSelected: (sort) => show(query.copyWith(sort: sort)),
          ),
          IconButton(
            onPressed: filter,
            tooltip: l10n.catalogFilters,
            icon: Badge.count(
              count: query.filterCount,
              isLabelVisible: query.filterCount > 0,
              child: const Icon(Icons.tune),
            ),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          try {
            ref.invalidate(listingsControllerProvider(query));
            await ref.read(listingsControllerProvider(query).future);
          } on Object {
            // The list shows the failure.
          }
        },
        // The second listener is for a list too short to scroll, which never reports one.
        child: NotificationListener<ScrollUpdateNotification>(
          onNotification: (n) => loadMoreNear(n.metrics, n.depth),
          child: NotificationListener<ScrollMetricsNotification>(
            onNotification: (n) => loadMoreNear(n.metrics, n.depth),
            child: CustomScrollView(
              // A new query starts at the top of its own list.
              key: ValueKey(query),
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [
                SliverToBoxAdapter(
                  child: ContentWidth(
                    child: _TypeChips(
                      selected: query.type,
                      onSelected: (type) => show(query.withType(type)),
                    ),
                  ),
                ),
                if (feed case AsyncData(:final value)
                    when value.items.isNotEmpty) ...[
                  SliverList.builder(
                    itemCount: value.items.length,
                    itemBuilder: (context, index) {
                      final listing = value.items[index];
                      return ContentWidth(
                        key: ValueKey(listing.slug),
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 16),
                          child: ListingCard(
                            listing: listing,
                            onTap: () =>
                                context.go(AppRoute.listingPath(listing.slug)),
                          ),
                        ),
                      );
                    },
                  ),
                  SliverToBoxAdapter(
                    child: _More(
                      feed: value,
                      onRetry: () => ref
                          .read(listingsControllerProvider(query).notifier)
                          .loadMore(),
                    ),
                  ),
                ] else
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: AsyncValueView(
                      value: feed,
                      onRetry: () =>
                          ref.invalidate(listingsControllerProvider(query)),
                      data: (_) => _Empty(
                        filtered: query.filterCount > 0,
                        onClear: () => show(query.withoutFilters()),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TypeChips extends StatelessWidget {
  const _TypeChips({required this.selected, required this.onSelected});

  final ListingType? selected;
  final ValueChanged<ListingType?> onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: 8, bottom: 16),
      child: Wrap(
        spacing: 8,
        runSpacing: 4,
        children: [
          for (final (type, label) in [
            (null, l10n.catalogAll),
            (ListingType.tour, l10n.catalogTours),
            (ListingType.hotel, l10n.catalogHotels),
            (ListingType.visa, l10n.catalogVisas),
          ])
            ChoiceChip(
              label: Text(label),
              selected: type == selected,
              onSelected: (_) => onSelected(type),
            ),
        ],
      ),
    );
  }
}

/// Below the list: a spinner while more loads, or why it did not with a retry button.
class _More extends StatelessWidget {
  const _More({required this.feed, required this.onRetry});

  final ListingFeed feed;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final failure = feed.moreFailure;
    if (failure != null) {
      return ContentWidth(
        child: Padding(
          padding: const EdgeInsets.only(bottom: 24),
          child: Column(
            children: [
              Text(
                AsyncValueView.failureMessage(failure, l10n),
                textAlign: TextAlign.center,
              ),
              TextButton(onPressed: onRetry, child: Text(l10n.retry)),
            ],
          ),
        ),
      );
    }
    if (feed.next == null) return const SizedBox(height: 8);
    // Room for the spinner is kept while there is more, so the list does not jump.
    return SizedBox(
      height: 72,
      child: feed.loadingMore
          ? Center(
              child: CircularProgressIndicator(semanticsLabel: l10n.loading),
            )
          : null,
    );
  }
}

class _Empty extends StatelessWidget {
  const _Empty({required this.filtered, required this.onClear});

  final bool filtered;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              filtered ? l10n.catalogNoMatch : l10n.catalogEmpty,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            if (filtered) ...[
              const SizedBox(height: 16),
              FilledButton(
                onPressed: onClear,
                child: Text(l10n.catalogClearFilters),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
