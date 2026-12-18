import 'package:dgte_degrees/core/network/api_failure.dart';
import 'package:dgte_degrees/core/network/api_page.dart';
import 'package:dgte_degrees/features/catalog/data/listing_summary.dart';
import 'package:flutter/foundation.dart';

/// The listings loaded so far for one query, and how loading more is going.
@immutable
class ListingFeed {
  const ListingFeed({
    required this.items,
    required this.next,
    this.loadingMore = false,
    this.moreFailure,
  });

  final List<ListingSummary> items;

  /// The next page; null once everything is loaded.
  final Uri? next;
  final bool loadingMore;

  /// Why the last try to load more failed; null when it did not.
  final ApiFailure? moreFailure;

  ListingFeed asLoadingMore() =>
      ListingFeed(items: items, next: next, loadingMore: true);

  ListingFeed withFailure(ApiFailure failure) =>
      ListingFeed(items: items, next: next, moreFailure: failure);

  /// With [page] at the end. A listing published meanwhile pushes others onto the next page,
  /// so one already here is not added again.
  ListingFeed withPage(ApiPage<ListingSummary> page) {
    final known = {for (final item in items) item.slug};
    return ListingFeed(
      items: [...items, ...page.items.where((item) => known.add(item.slug))],
      next: page.next,
    );
  }
}
