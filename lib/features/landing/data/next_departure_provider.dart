import 'package:dgte_degrees/core/time/today_provider.dart';
import 'package:dgte_degrees/features/catalog/data/catalog_repository_provider.dart';
import 'package:dgte_degrees/features/catalog/data/listing_summary.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'next_departure_provider.g.dart';

/// The tour that leaves next, for the landing page's hero; null when none does.
@riverpod
Future<ListingSummary?> nextDeparture(Ref ref) => ref
    .watch(catalogRepositoryProvider)
    .nextDeparture(ref.watch(todayProvider));
