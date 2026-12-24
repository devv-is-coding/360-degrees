import 'package:dgte_degrees/core/money/money.dart';
import 'package:dgte_degrees/core/time/calendar_date.dart';
import 'package:dgte_degrees/features/catalog/data/listing_type.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'booking_line.freezed.dart';
part 'booking_line.g.dart';

/// One option booked, as it was when it was booked (docs/API.md, *Bookings*, `lines`). The days
/// are a tour's own, a stay's, or the one a package is for; null for a service without any.
/// [nights] is set on stays only. [listingSlug] is null once the listing is no longer on sale,
/// and [imageUrl] is its picture as it is now.
@freezed
abstract class BookingLine with _$BookingLine {
  const factory BookingLine({
    required int? optionId,
    required String listingName,
    String? listingSlug,
    Uri? imageUrl,
    required String optionName,
    @JsonKey(unknownEnumValue: ListingType.unknown) required ListingType type,
    required int quantity,
    required int? nights,
    @CalendarDateConverter() required CalendarDate? startsOn,
    @CalendarDateConverter() required CalendarDate? endsOn,
    required int? adults,
    required int? kids,
    required Money unitPrice,
    required Money lineTotal,
  }) = _BookingLine;

  factory BookingLine.fromJson(Map<String, Object?> json) =>
      _$BookingLineFromJson(json);
}
