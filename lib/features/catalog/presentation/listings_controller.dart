import 'package:dgte_degrees/core/network/api_failure.dart';
import 'package:dgte_degrees/features/catalog/data/catalog_repository_provider.dart';
import 'package:dgte_degrees/features/catalog/data/listing_query.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_feed.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'listings_controller.g.dart';

/// The listings a query asks for, page by page. Each query has its own, so an answer to an
/// earlier filter can never land in a later one's list.
@riverpod
class ListingsController extends _$ListingsController {
  @override
  Future<ListingFeed> build(ListingQuery query) async {
    final page = await ref.watch(catalogRepositoryProvider).listings(query);
    return const ListingFeed(items: [], next: null).withPage(page);
  }

  /// Loads the next page, if there is one and nothing is loading already.
  Future<void> loadMore() async {
    final feed = state.value;
    final next = feed?.next;
    if (feed == null || next == null || feed.loadingMore || state.isLoading) {
      return;
    }
    final loading = feed.asLoadingMore();
    state = AsyncData(loading);
    ListingFeed result;
    try {
      result = loading.withPage(
        await ref.read(catalogRepositoryProvider).more(next),
      );
    } on ApiFailure catch (failure) {
      result = loading.withFailure(failure);
    }
    // Left the screen, or refreshed meanwhile: the new list must not get the old one's page.
    if (!ref.mounted || state.isLoading || !identical(state.value, loading)) {
      return;
    }
    state = AsyncData(result);
  }
}
