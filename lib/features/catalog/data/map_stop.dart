import 'package:dgte_degrees/features/catalog/data/itinerary.dart';
import 'package:dgte_degrees/features/catalog/data/route_point.dart';
import 'package:flutter/foundation.dart';
import 'package:latlong2/latlong.dart';

/// A place on a tour's map, with the [numbers] of the stops there, as the list counts them: a
/// tour that comes back to a place has more than one.
@immutable
class MapStop {
  const MapStop({required this.place, required this.numbers});

  final LatLng place;
  final List<int> numbers;

  /// The places of [itinerary] in the order they are reached. A point that belongs to no stop,
  /// or is not on the globe, is left out.
  static List<MapStop> of(Itinerary itinerary) {
    final numberOf = {
      for (final (i, stop) in itinerary.stops.indexed) stop.sequence: i + 1,
    };
    final numbers = <LatLng, List<int>>{};
    for (final point in itinerary.route ?? const <RoutePoint>[]) {
      final number = numberOf[point.sequence];
      if (number == null ||
          point.latitude.abs() > 90 ||
          point.longitude.abs() > 180) {
        continue;
      }
      numbers
          .putIfAbsent(LatLng(point.latitude, point.longitude), () => [])
          .add(number);
    }
    return [
      for (final MapEntry(key: place, value: numbers) in numbers.entries)
        MapStop(place: place, numbers: numbers),
    ];
  }
}
