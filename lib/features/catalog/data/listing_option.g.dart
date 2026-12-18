// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'listing_option.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ListingOption _$ListingOptionFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_ListingOption',
      json,
      ($checkedConvert) {
        final val = _ListingOption(
          id: $checkedConvert('id', (v) => (v as num).toInt()),
          name: $checkedConvert('name', (v) => v as String),
          description: $checkedConvert('description', (v) => v as String?),
          availability: $checkedConvert(
            'availability',
            (v) => $enumDecode(
              _$OptionAvailabilityEnumMap,
              v,
              unknownValue: OptionAvailability.unknown,
            ),
          ),
          price: $checkedConvert(
            'price',
            (v) => Money.fromJson(v as Map<String, dynamic>),
          ),
          minNights: $checkedConvert('min_nights', (v) => (v as num?)?.toInt()),
          maxNights: $checkedConvert('max_nights', (v) => (v as num?)?.toInt()),
        );
        return val;
      },
      fieldKeyMap: const {'minNights': 'min_nights', 'maxNights': 'max_nights'},
    );

Map<String, dynamic> _$ListingOptionToJson(_ListingOption instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'availability': _$OptionAvailabilityEnumMap[instance.availability]!,
      'price': instance.price.toJson(),
      'min_nights': instance.minNights,
      'max_nights': instance.maxNights,
    };

const _$OptionAvailabilityEnumMap = {
  OptionAvailability.capacity: 'capacity',
  OptionAvailability.nightly: 'nightly',
  OptionAvailability.unlimited: 'unlimited',
  OptionAvailability.unknown: 'unknown',
};
