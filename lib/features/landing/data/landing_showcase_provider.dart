import 'package:dgte_degrees/features/catalog/data/catalog_repository_provider.dart';
import 'package:dgte_degrees/features/catalog/data/newest_of_each_type_provider.dart';
import 'package:dgte_degrees/features/landing/data/landing_showcase.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'landing_showcase_provider.g.dart';

/// The newest listing of each kind: their photos and the review to quote, for the landing page.
@riverpod
Future<LandingShowcase> landingShowcase(Ref ref) async {
  final listings = await ref.watch(newestOfEachTypeProvider.future);
  final catalog = ref.watch(catalogRepositoryProvider);
  return collectLandingShowcase(listings, catalog.showcase);
}
