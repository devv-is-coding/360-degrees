import 'package:dgte_degrees/features/catalog/data/catalog_repository_provider.dart';
import 'package:dgte_degrees/features/catalog/data/listing_summary.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'newest_of_each_type_provider.g.dart';

/// The newest listing of each kind the agency sells, for the web landing page: a card each in
/// its trips section.
@riverpod
Future<List<ListingSummary>> newestOfEachType(Ref ref) =>
    ref.watch(catalogRepositoryProvider).newestOfEachType();
