import 'package:dgte_degrees/core/network/api_client.dart';
import 'package:dgte_degrees/core/network/api_failure.dart';
import 'package:dgte_degrees/core/network/api_page.dart';
import 'package:dgte_degrees/core/time/calendar_date.dart';
import 'package:dgte_degrees/features/catalog/data/destination.dart';
import 'package:dgte_degrees/features/catalog/data/listing.dart';
import 'package:dgte_degrees/features/catalog/data/listing_media.dart';
import 'package:dgte_degrees/features/catalog/data/listing_query.dart';
import 'package:dgte_degrees/features/catalog/data/listing_review.dart';
import 'package:dgte_degrees/features/catalog/data/listing_showcase.dart';
import 'package:dgte_degrees/features/catalog/data/listing_sort.dart';
import 'package:dgte_degrees/features/catalog/data/listing_summary.dart';
import 'package:dgte_degrees/features/catalog/data/listing_type.dart';
import 'package:dgte_degrees/features/catalog/data/media_type.dart';
import 'package:dgte_degrees/features/catalog/data/option_stock.dart';

/// Reads the agency's published listings (`GET listings`). Guests may browse: no token needed.
class CatalogRepository {
  CatalogRepository(this._api);

  final ApiClient _api;

  /// The most nights one [availability] request may cover.
  static const int maxAvailabilityNights = 62;

  /// The first page of the listings [query] asks for; [perPage] is the API's own (20) when
  /// null. Load more with [more].
  Future<ApiPage<ListingSummary>> listings(
    ListingQuery query, {
    int? perPage,
  }) => _api.getPage(
    'listings',
    query: {...query.toParameters(), 'per_page': ?perPage},
    item: ListingSummary.fromJson,
  );

  /// The page at [next], a previous page's [ApiPage.next], which keeps its filters.
  Future<ApiPage<ListingSummary>> more(Uri next) =>
      _api.getPage('$next', item: ListingSummary.fromJson);

  /// The whole page of the listing [slug]. One that is unknown or unpublished is an
  /// [ApiRefusal] (`404 not_found`).
  Future<Listing> listing(String slug) => _api.get(
    _path(slug),
    decode: (data) => Listing.fromJson(data! as Map<String, Object?>),
  );

  /// What is left of each option of the listing [slug] for the nights from [from] up to, not
  /// including, [to]: at least one, at most [maxAvailabilityNights]. Needs the plan's
  /// `inventory`.
  Future<List<OptionStock>> availability(
    String slug, {
    required CalendarDate from,
    required CalendarDate to,
  }) => _api.get(
    '${_path(slug)}/availability',
    query: {'from': from.toJson(), 'to': to.toJson()},
    decode: (data) => [
      for (final stock in data! as List<Object?>)
        OptionStock.fromJson(stock! as Map<String, Object?>),
    ],
  );

  /// The places the published tours stop at, most visited first.
  Future<List<Destination>> destinations() => _api.get(
    'destinations',
    decode: (data) => [
      for (final place in data! as List<Object?>)
        Destination.fromJson(place! as Map<String, Object?>),
    ],
  );

  /// The tour that leaves soonest, on [today] or later; null when none does.
  Future<ListingSummary?> nextDeparture(CalendarDate today) async {
    final page = await listings(
      ListingQuery(
        type: ListingType.tour,
        sort: ListingSort.departure,
        departsFrom: today,
      ),
      perPage: 1,
    );
    return page.items.firstOrNull;
  }

  /// The newest published listing of each kind the agency sells: a tour, a hotel stay, then a
  /// visa service. A kind with no listing, or whose request fails, is left out; only when
  /// every request fails does the failure pass on.
  Future<List<ListingSummary>> newestOfEachType() async {
    ApiFailure? failure;
    Future<ListingSummary?> newestOf(ListingType type) async {
      try {
        final page = await listings(ListingQuery(type: type), perPage: 1);
        return page.items.firstOrNull;
      } on ApiFailure catch (e) {
        failure = e;
        return null;
      }
    }

    final found = await Future.wait([
      for (final type in const [
        ListingType.tour,
        ListingType.hotel,
        ListingType.visa,
      ])
        newestOf(type),
    ]);
    final newest = found.nonNulls.toList(growable: false);
    if (newest.isEmpty && failure != null) throw failure!;
    return newest;
  }

  /// The pictures and reviews of the listing [slug] (`GET listings/{slug}`), in the API's
  /// order. Videos, documents and media of a type the app does not know are left out.
  Future<ListingShowcase> showcase(String slug) => _api.get(
    _path(slug),
    decode: (data) {
      final listing = data! as Map<String, Object?>;
      final media = listing['media']! as List<Object?>;
      final reviews = listing['reviews']! as List<Object?>;
      return ListingShowcase(
        photos: [
          for (final item in media)
            ListingMedia.fromJson(item! as Map<String, Object?>),
        ].where((m) => m.type == MediaType.image).toList(growable: false),
        reviews: [
          for (final item in reviews)
            ListingReview.fromJson(item! as Map<String, Object?>),
        ],
      );
    },
  );

  static String _path(String slug) => 'listings/${Uri.encodeComponent(slug)}';
}
