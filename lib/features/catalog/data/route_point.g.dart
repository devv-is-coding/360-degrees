// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'route_point.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RoutePoint _$RoutePointFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_RoutePoint', json, ($checkedConvert) {
      final val = _RoutePoint(
        sequence: $checkedConvert('sequence', (v) => (v as num).toInt()),
        latitude: $checkedConvert('latitude', (v) => (v as num).toDouble()),
        longitude: $checkedConvert('longitude', (v) => (v as num).toDouble()),
      );
      return val;
    });

Map<String, dynamic> _$RoutePointToJson(_RoutePoint instance) =>
    <String, dynamic>{
      'sequence': instance.sequence,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
    };
