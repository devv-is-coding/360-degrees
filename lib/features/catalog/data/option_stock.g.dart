// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'option_stock.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OptionStock _$OptionStockFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_OptionStock', json, ($checkedConvert) {
      final val = _OptionStock(
        optionId: $checkedConvert('option_id', (v) => (v as num).toInt()),
        availability: $checkedConvert(
          'availability',
          (v) => $enumDecode(
            _$OptionAvailabilityEnumMap,
            v,
            unknownValue: OptionAvailability.unknown,
          ),
        ),
        available: $checkedConvert('available', (v) => (v as num?)?.toInt()),
        nights: $checkedConvert(
          'nights',
          (v) => (v as List<dynamic>?)
              ?.map((e) => NightStock.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    }, fieldKeyMap: const {'optionId': 'option_id'});

Map<String, dynamic> _$OptionStockToJson(_OptionStock instance) =>
    <String, dynamic>{
      'option_id': instance.optionId,
      'availability': _$OptionAvailabilityEnumMap[instance.availability]!,
      'available': instance.available,
      'nights': instance.nights?.map((e) => e.toJson()).toList(),
    };

const _$OptionAvailabilityEnumMap = {
  OptionAvailability.capacity: 'capacity',
  OptionAvailability.nightly: 'nightly',
  OptionAvailability.unlimited: 'unlimited',
  OptionAvailability.unknown: 'unknown',
};
