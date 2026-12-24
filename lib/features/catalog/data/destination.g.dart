// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'destination.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Destination _$DestinationFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_Destination',
  json,
  ($checkedConvert) {
    final val = _Destination(
      name: $checkedConvert('name', (v) => v as String),
      countryCode: $checkedConvert('country_code', (v) => v as String?),
      imageUrl: $checkedConvert(
        'image_url',
        (v) => v == null ? null : Uri.parse(v as String),
      ),
      trips: $checkedConvert('trips', (v) => (v as num).toInt()),
    );
    return val;
  },
  fieldKeyMap: const {'countryCode': 'country_code', 'imageUrl': 'image_url'},
);

Map<String, dynamic> _$DestinationToJson(_Destination instance) =>
    <String, dynamic>{
      'name': instance.name,
      'country_code': instance.countryCode,
      'image_url': instance.imageUrl?.toString(),
      'trips': instance.trips,
    };
