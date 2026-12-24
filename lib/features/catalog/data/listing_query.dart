import 'package:dgte_degrees/core/time/calendar_date.dart';
import 'package:dgte_degrees/features/catalog/data/listing_sort.dart';
import 'package:dgte_degrees/features/catalog/data/listing_type.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'listing_query.freezed.dart';

/// What to ask `GET listings` for (docs/API.md, *Catalog*). Prices are in minor units
/// (centavos). [search] is part of a listing's name or of a place a tour stops at. [locality],
/// [departsFrom] and [departsTo] narrow tours only: a stay or a visa has no stops and no
/// departure.
@freezed
abstract class ListingQuery with _$ListingQuery {
  const factory ListingQuery({
    ListingType? type,
    @Default(ListingSort.newest) ListingSort sort,
    int? minPrice,
    int? maxPrice,
    String? search,
    String? locality,
    CalendarDate? departsFrom,
    CalendarDate? departsTo,
  }) = _ListingQuery;

  const ListingQuery._();

  /// The most characters of [search] the API takes.
  static const int maxSearch = 100;

  /// Whether [type] can have stops and departures: tours, or no type chosen.
  bool get coversTours => type == null || type == ListingType.tour;

  /// How many filters are set besides the type: price, place, dates.
  int get filterCount => [
    minPrice != null || maxPrice != null,
    locality != null,
    departsFrom != null || departsTo != null,
  ].where((set) => set).length;

  /// This query for [type], without the filters and the sort that type cannot use, so nothing
  /// hidden narrows the list.
  ListingQuery withType(ListingType? type) {
    final next = copyWith(type: type);
    if (next.coversTours) return next;
    return next.copyWith(
      sort: sort == ListingSort.departure ? ListingSort.newest : sort,
      locality: null,
      departsFrom: null,
      departsTo: null,
    );
  }

  /// This query for tours that stop at [place]; null for any place. A stay or a visa has no
  /// stops, so looking for a place shows tours.
  ListingQuery withPlace(String? place) => copyWith(
    type: place == null || coversTours ? type : ListingType.tour,
    locality: place,
  );

  /// This query with its type, order and words, and no filter.
  ListingQuery withoutFilters() =>
      ListingQuery(type: type, sort: sort, search: search);

  /// The query parameters the API takes, only those that are set.
  Map<String, Object?> toParameters() => {
    'type': ?type?.name,
    'sort': sort.apiName,
    'min_price': ?minPrice,
    'max_price': ?maxPrice,
    'search': ?search,
    'locality': ?locality,
    'from': ?departsFrom?.toJson(),
    'to': ?departsTo?.toJson(),
  };
}
