import 'package:dgte_degrees/core/money/money.dart';
import 'package:dgte_degrees/core/time/calendar_date.dart';
import 'package:dgte_degrees/features/catalog/data/listing_rating.dart';
import 'package:dgte_degrees/features/catalog/data/listing_type.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'listing_summary.freezed.dart';
part 'listing_summary.g.dart';

/// One listing in `GET listings` (docs/API.md, *Catalog*). [departsOn] and [returnsOn] are
/// calendar dates, set on tours only. [fromPrice] is the cheapest active option, null when
/// the listing has none.
@freezed
abstract class ListingSummary with _$ListingSummary {
  const factory ListingSummary({
    required String slug,
    required String name,
    @JsonKey(unknownEnumValue: ListingType.unknown) required ListingType type,
    required String? summary,
    required Money? fromPrice,
    required Uri? imageUrl,
    required ListingRating rating,
    @CalendarDateConverter() required CalendarDate? departsOn,
    @CalendarDateConverter() required CalendarDate? returnsOn,
  }) = _ListingSummary;

  factory ListingSummary.fromJson(Map<String, Object?> json) =>
      _$ListingSummaryFromJson(json);
}
