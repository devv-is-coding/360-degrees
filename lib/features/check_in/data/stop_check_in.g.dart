// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stop_check_in.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StopCheckIn _$StopCheckInFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_StopCheckIn', json, ($checkedConvert) {
      final val = _StopCheckIn(
        stop: $checkedConvert('stop', (v) => v as String),
        booking: $checkedConvert('booking', (v) => v as String),
        checkedInAt: $checkedConvert(
          'checked_in_at',
          (v) => const UtcDateTimeConverter().fromJson(v as String),
        ),
      );
      return val;
    }, fieldKeyMap: const {'checkedInAt': 'checked_in_at'});

Map<String, dynamic> _$StopCheckInToJson(
  _StopCheckIn instance,
) => <String, dynamic>{
  'stop': instance.stop,
  'booking': instance.booking,
  'checked_in_at': const UtcDateTimeConverter().toJson(instance.checkedInAt),
};
