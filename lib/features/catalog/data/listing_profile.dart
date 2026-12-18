import 'package:dgte_degrees/core/time/calendar_date.dart';
import 'package:dgte_degrees/features/catalog/data/listing_type.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'listing_profile.freezed.dart';
part 'listing_profile.g.dart';

/// What a listing's type adds to it (docs/API.md, *Catalog*, `profile`). The agency fills
/// these in, so any of them can be missing: a missing list reads as empty.
@Freezed(unionKey: 'type')
sealed class ListingProfile with _$ListingProfile {
  const factory ListingProfile.tour({
    int? maxAdults,
    int? maxKids,
    int? baggageAllowanceKg,
    String? meetingPoint,
    @Default(<String>[]) List<String> inclusions,
    @CalendarDateConverter() CalendarDate? departsOn,
    @CalendarDateConverter() CalendarDate? returnsOn,
  }) = TourProfile;

  /// [checkInTime] and [checkOutTime] are clock times at the hotel, as `14:00:00`.
  const factory ListingProfile.hotel({
    int? maxAdults,
    @Default(<String>[]) List<String> amenities,
    String? checkInTime,
    String? checkOutTime,
  }) = HotelProfile;

  const factory ListingProfile.visa({
    int? processingDaysMin,
    int? processingDaysMax,
    int? validityDays,
    @Default(<String>[]) List<String> requirements,
  }) = VisaProfile;

  factory ListingProfile.fromJson(Map<String, Object?> json) =>
      _$ListingProfileFromJson(json);

  /// The profile of a listing of [type]; null without one, or for a type the app does not
  /// know, whose fields it cannot know either.
  static ListingProfile? of(ListingType type, Map<String, Object?>? json) =>
      json == null || type == ListingType.unknown
      ? null
      : ListingProfile.fromJson({...json, 'type': type.name});
}
