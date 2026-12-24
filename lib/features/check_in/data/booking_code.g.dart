// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'booking_code.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BookingCode _$BookingCodeFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_BookingCode', json, ($checkedConvert) {
      final val = _BookingCode(
        code: $checkedConvert('code', (v) => v as String),
        expiresAt: $checkedConvert(
          'expires_at',
          (v) => const UtcDateTimeConverter().fromJson(v as String),
        ),
      );
      return val;
    }, fieldKeyMap: const {'expiresAt': 'expires_at'});

Map<String, dynamic> _$BookingCodeToJson(_BookingCode instance) =>
    <String, dynamic>{
      'code': instance.code,
      'expires_at': const UtcDateTimeConverter().toJson(instance.expiresAt),
    };
