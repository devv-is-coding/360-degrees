import 'package:dgte_degrees/features/catalog/data/listing_query.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'explore_query.g.dart';

/// What the customer is looking for in the Explore tab.
@riverpod
class ExploreQuery extends _$ExploreQuery {
  @override
  ListingQuery build() => const ListingQuery();

  void show(ListingQuery query) => state = query;
}
