// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'itinerary_stop.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ItineraryStop _$ItineraryStopFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_ItineraryStop',
      json,
      ($checkedConvert) {
        final val = _ItineraryStop(
          sequence: $checkedConvert('sequence', (v) => (v as num).toInt()),
          location: $checkedConvert('location', (v) => v as String),
          countryCode: $checkedConvert('country_code', (v) => v as String?),
          startsOn: $checkedConvert(
            'starts_on',
            (v) => _$JsonConverterFromJson<String, CalendarDate>(
              v,
              const CalendarDateConverter().fromJson,
            ),
          ),
          endsOn: $checkedConvert(
            'ends_on',
            (v) => _$JsonConverterFromJson<String, CalendarDate>(
              v,
              const CalendarDateConverter().fromJson,
            ),
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'countryCode': 'country_code',
        'startsOn': 'starts_on',
        'endsOn': 'ends_on',
      },
    );

Map<String, dynamic> _$ItineraryStopToJson(_ItineraryStop instance) =>
    <String, dynamic>{
      'sequence': instance.sequence,
      'location': instance.location,
      'country_code': instance.countryCode,
      'starts_on': _$JsonConverterToJson<String, CalendarDate>(
        instance.startsOn,
        const CalendarDateConverter().toJson,
      ),
      'ends_on': _$JsonConverterToJson<String, CalendarDate>(
        instance.endsOn,
        const CalendarDateConverter().toJson,
      ),
    };

Value? _$JsonConverterFromJson<Json, Value>(
  Object? json,
  Value? Function(Json json) fromJson,
) => json == null ? null : fromJson(json as Json);

Json? _$JsonConverterToJson<Json, Value>(
  Value? value,
  Json? Function(Value value) toJson,
) => value == null ? null : toJson(value);
