import 'package:dgte_degrees/core/network/api_page.dart';
import 'package:dgte_degrees/features/catalog/data/catalog_repository_provider.dart';
import 'package:dgte_degrees/features/catalog/data/listing_query.dart';
import 'package:dgte_degrees/features/catalog/data/listing_summary.dart';
import 'package:dgte_degrees/shared/paging/paged_feed.dart';
import 'package:dgte_degrees/shared/paging/paged_notifier.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'listings_controller.g.dart';

/// The listings a query asks for, page by page. Each query has its own, so an answer to an
/// earlier filter can never land in a later one's list.
@riverpod
class ListingsController extends _$ListingsController
    with PagedNotifier<ListingSummary> {
  @override
  Future<PagedFeed<ListingSummary>> build(ListingQuery query) async {
    final page = await ref.watch(catalogRepositoryProvider).listings(query);
    return PagedFeed<ListingSummary>(idOf: (listing) => listing.slug)
        .withPage(page);
  }

  @override
  Future<ApiPage<ListingSummary>> fetchMore(Uri next) =>
      ref.read(catalogRepositoryProvider).more(next);
}
