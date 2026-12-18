import 'package:dgte_degrees/features/catalog/data/itinerary_stop.dart';
import 'package:dgte_degrees/features/catalog/data/route_point.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'itinerary.freezed.dart';
part 'itinerary.g.dart';

/// Where a tour goes (docs/API.md, *Catalog*, `itinerary`). [route] is null when the agency's
/// plan has no map; the [stops] always show.
@freezed
abstract class Itinerary with _$Itinerary {
  const factory Itinerary({
    @Default(<ItineraryStop>[]) List<ItineraryStop> stops,
    required List<RoutePoint>? route,
  }) = _Itinerary;

  factory Itinerary.fromJson(Map<String, Object?> json) =>
      _$ItineraryFromJson(json);
}
