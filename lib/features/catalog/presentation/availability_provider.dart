import 'package:dgte_degrees/core/time/calendar_date.dart';
import 'package:dgte_degrees/features/catalog/data/catalog_repository_provider.dart';
import 'package:dgte_degrees/features/catalog/data/option_stock.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'availability_provider.g.dart';

/// What is left of each option of the listing [slug] for the nights from [from] up to [to].
@riverpod
Future<List<OptionStock>> availability(
  Ref ref,
  String slug,
  CalendarDate from,
  CalendarDate to,
) =>
    ref.watch(catalogRepositoryProvider).availability(slug, from: from, to: to);
