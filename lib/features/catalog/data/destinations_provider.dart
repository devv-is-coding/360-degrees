import 'package:dgte_degrees/features/catalog/data/catalog_repository_provider.dart';
import 'package:dgte_degrees/features/catalog/data/destination.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'destinations_provider.g.dart';

/// The places the agency's tours stop at, most visited first.
@riverpod
Future<List<Destination>> destinations(Ref ref) =>
    ref.watch(catalogRepositoryProvider).destinations();
