// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'money.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Money _$MoneyFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_Money', json, ($checkedConvert) {
      final val = _Money(
        amountMinor: $checkedConvert('amount_minor', (v) => _exactInt(v)),
        currency: $checkedConvert('currency', (v) => v as String),
        formatted: $checkedConvert('formatted', (v) => v as String),
      );
      return val;
    }, fieldKeyMap: const {'amountMinor': 'amount_minor'});

Map<String, dynamic> _$MoneyToJson(_Money instance) => <String, dynamic>{
  'amount_minor': instance.amountMinor,
  'currency': instance.currency,
  'formatted': instance.formatted,
};
