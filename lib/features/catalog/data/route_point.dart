import 'package:freezed_annotation/freezed_annotation.dart';

part 'route_point.freezed.dart';
part 'route_point.g.dart';

/// Where a tour's stop is on the map (docs/API.md, *Catalog*, `itinerary.route`).
@freezed
abstract class RoutePoint with _$RoutePoint {
  const factory RoutePoint({
    required int sequence,
    required double latitude,
    required double longitude,
  }) = _RoutePoint;

  factory RoutePoint.fromJson(Map<String, Object?> json) =>
      _$RoutePointFromJson(json);
}
