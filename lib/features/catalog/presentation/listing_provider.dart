import 'package:dgte_degrees/features/catalog/data/catalog_repository_provider.dart';
import 'package:dgte_degrees/features/catalog/data/listing.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'listing_provider.g.dart';

/// One listing's whole page.
@riverpod
Future<Listing> listing(Ref ref, String slug) =>
    ref.watch(catalogRepositoryProvider).listing(slug);
