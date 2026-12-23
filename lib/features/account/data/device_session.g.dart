// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_session.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DeviceSession _$DeviceSessionFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_DeviceSession',
      json,
      ($checkedConvert) {
        final val = _DeviceSession(
          id: $checkedConvert('id', (v) => (v as num).toInt()),
          device: $checkedConvert('device', (v) => v as String),
          lastUsedAt: $checkedConvert(
            'last_used_at',
            (v) => _$JsonConverterFromJson<String, DateTime>(
              v,
              const UtcDateTimeConverter().fromJson,
            ),
          ),
          createdAt: $checkedConvert(
            'created_at',
            (v) => _$JsonConverterFromJson<String, DateTime>(
              v,
              const UtcDateTimeConverter().fromJson,
            ),
          ),
          current: $checkedConvert('current', (v) => v as bool),
        );
        return val;
      },
      fieldKeyMap: const {
        'lastUsedAt': 'last_used_at',
        'createdAt': 'created_at',
      },
    );

Map<String, dynamic> _$DeviceSessionToJson(_DeviceSession instance) =>
    <String, dynamic>{
      'id': instance.id,
      'device': instance.device,
      'last_used_at': _$JsonConverterToJson<String, DateTime>(
        instance.lastUsedAt,
        const UtcDateTimeConverter().toJson,
      ),
      'created_at': _$JsonConverterToJson<String, DateTime>(
        instance.createdAt,
        const UtcDateTimeConverter().toJson,
      ),
      'current': instance.current,
    };

Value? _$JsonConverterFromJson<Json, Value>(
  Object? json,
  Value? Function(Json json) fromJson,
) => json == null ? null : fromJson(json as Json);

Json? _$JsonConverterToJson<Json, Value>(
  Value? value,
  Json? Function(Value value) toJson,
) => value == null ? null : toJson(value);
