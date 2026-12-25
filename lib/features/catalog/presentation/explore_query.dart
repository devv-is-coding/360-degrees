import 'package:dgte_degrees/features/catalog/data/listing_query.dart';
import 'package:dgte_degrees/features/catalog/data/listing_type.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'explore_query.g.dart';

/// What the customer is looking for in the Explore tab.
@riverpod
class ExploreQuery extends _$ExploreQuery {
  /// What Explore opens with: the newest tours.
  static const start = ListingQuery(type: ListingType.tour);

  @override
  ListingQuery build() => start;

  void show(ListingQuery query) => state = query;
}
