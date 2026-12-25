import 'package:dgte_degrees/features/catalog/data/catalog_repository_provider.dart';
import 'package:dgte_degrees/features/catalog/data/listing_query.dart';
import 'package:dgte_degrees/features/catalog/data/listing_summary.dart';
import 'package:dgte_degrees/features/catalog/data/listing_type.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'newest_tours_provider.g.dart';

/// The newest tours, as the app's Explore opens on them: their photos show in turn in the landing
/// page's hero, and they fill the picture of the app on a phone.
@riverpod
Future<List<ListingSummary>> newestTours(Ref ref) async {
  final tours = await ref
      .watch(catalogRepositoryProvider)
      .listings(const ListingQuery(type: ListingType.tour));
  return tours.items;
}
