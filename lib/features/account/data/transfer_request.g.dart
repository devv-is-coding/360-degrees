// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transfer_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TransferRequest _$TransferRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_TransferRequest',
      json,
      ($checkedConvert) {
        final val = _TransferRequest(
          id: $checkedConvert('id', (v) => (v as num).toInt()),
          status: $checkedConvert(
            'status',
            (v) => $enumDecode(
              _$TransferStatusEnumMap,
              v,
              unknownValue: TransferStatus.unknown,
            ),
          ),
          fromAgency: $checkedConvert(
            'from_agency',
            (v) => v as String,
            readValue: _agencyName,
          ),
          toAgency: $checkedConvert(
            'to_agency',
            (v) => v as String,
            readValue: _agencyName,
          ),
          declineReason: $checkedConvert('decline_reason', (v) => v as String?),
        );
        return val;
      },
      fieldKeyMap: const {
        'fromAgency': 'from_agency',
        'toAgency': 'to_agency',
        'declineReason': 'decline_reason',
      },
    );

Map<String, dynamic> _$TransferRequestToJson(_TransferRequest instance) =>
    <String, dynamic>{
      'id': instance.id,
      'status': _$TransferStatusEnumMap[instance.status]!,
      'from_agency': instance.fromAgency,
      'to_agency': instance.toAgency,
      'decline_reason': instance.declineReason,
    };

const _$TransferStatusEnumMap = {
  TransferStatus.pending: 'pending',
  TransferStatus.released: 'released',
  TransferStatus.declined: 'declined',
  TransferStatus.cancelled: 'cancelled',
  TransferStatus.unknown: 'unknown',
};
