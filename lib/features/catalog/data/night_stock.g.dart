// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'night_stock.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NightStock _$NightStockFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_NightStock', json, ($checkedConvert) {
      final val = _NightStock(
        date: $checkedConvert(
          'date',
          (v) => const CalendarDateConverter().fromJson(v as String),
        ),
        available: $checkedConvert('available', (v) => (v as num).toInt()),
      );
      return val;
    });

Map<String, dynamic> _$NightStockToJson(_NightStock instance) =>
    <String, dynamic>{
      'date': const CalendarDateConverter().toJson(instance.date),
      'available': instance.available,
    };
