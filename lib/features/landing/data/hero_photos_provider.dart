import 'package:dgte_degrees/features/catalog/data/catalog_repository_provider.dart';
import 'package:dgte_degrees/features/catalog/data/featured_photos.dart';
import 'package:dgte_degrees/features/catalog/data/listing_query.dart';
import 'package:dgte_degrees/features/catalog/data/listing_type.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'hero_photos_provider.g.dart';

/// The photos the landing page's hero shows in turn: those of the newest tours, as at the top of
/// the app's Explore.
@riverpod
Future<List<Uri>> heroPhotos(Ref ref) async {
  final tours = await ref
      .watch(catalogRepositoryProvider)
      .listings(const ListingQuery(type: ListingType.tour));
  return featuredPhotos(tours.items);
}
