import 'package:dgte_degrees/core/time/calendar_date.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'itinerary_stop.freezed.dart';
part 'itinerary_stop.g.dart';

/// A place a tour stays at, and when (docs/API.md, *Catalog*, `itinerary.stops`).
@freezed
abstract class ItineraryStop with _$ItineraryStop {
  const factory ItineraryStop({
    required int sequence,
    required String location,
    required String? countryCode,
    @CalendarDateConverter() required CalendarDate? startsOn,
    @CalendarDateConverter() required CalendarDate? endsOn,
  }) = _ItineraryStop;

  factory ItineraryStop.fromJson(Map<String, Object?> json) =>
      _$ItineraryStopFromJson(json);
}
