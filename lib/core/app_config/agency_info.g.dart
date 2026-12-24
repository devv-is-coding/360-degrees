// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'agency_info.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AgencyInfo _$AgencyInfoFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_AgencyInfo',
  json,
  ($checkedConvert) {
    final val = _AgencyInfo(
      name: $checkedConvert('name', (v) => v as String),
      status: $checkedConvert(
        'status',
        (v) => $enumDecode(
          _$AgencyStatusEnumMap,
          v,
          unknownValue: AgencyStatus.unknown,
        ),
      ),
      readOnly: $checkedConvert('read_only', (v) => v as bool),
      notice: $checkedConvert('notice', (v) => v as String?),
      openedYear: $checkedConvert('opened_year', (v) => (v as num?)?.toInt()),
    );
    return val;
  },
  fieldKeyMap: const {'readOnly': 'read_only', 'openedYear': 'opened_year'},
);

Map<String, dynamic> _$AgencyInfoToJson(_AgencyInfo instance) =>
    <String, dynamic>{
      'name': instance.name,
      'status': _$AgencyStatusEnumMap[instance.status]!,
      'read_only': instance.readOnly,
      'notice': instance.notice,
      'opened_year': instance.openedYear,
    };

const _$AgencyStatusEnumMap = {
  AgencyStatus.active: 'active',
  AgencyStatus.pending: 'pending',
  AgencyStatus.paused: 'paused',
  AgencyStatus.suspended: 'suspended',
  AgencyStatus.closed: 'closed',
  AgencyStatus.unknown: 'unknown',
};
