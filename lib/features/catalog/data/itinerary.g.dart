// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'itinerary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Itinerary _$ItineraryFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_Itinerary',
  json,
  ($checkedConvert) {
    final val = _Itinerary(
      stops: $checkedConvert(
        'stops',
        (v) =>
            (v as List<dynamic>?)
                ?.map((e) => ItineraryStop.fromJson(e as Map<String, dynamic>))
                .toList() ??
            const <ItineraryStop>[],
      ),
      route: $checkedConvert(
        'route',
        (v) => (v as List<dynamic>?)
            ?.map((e) => RoutePoint.fromJson(e as Map<String, dynamic>))
            .toList(),
      ),
    );
    return val;
  },
);

Map<String, dynamic> _$ItineraryToJson(_Itinerary instance) =>
    <String, dynamic>{
      'stops': instance.stops.map((e) => e.toJson()).toList(),
      'route': instance.route?.map((e) => e.toJson()).toList(),
    };
