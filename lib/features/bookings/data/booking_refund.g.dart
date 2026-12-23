// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'booking_refund.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BookingRefund _$BookingRefundFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_BookingRefund',
      json,
      ($checkedConvert) {
        final val = _BookingRefund(
          id: $checkedConvert('id', (v) => (v as num).toInt()),
          status: $checkedConvert(
            'status',
            (v) => $enumDecode(
              _$RefundStatusEnumMap,
              v,
              unknownValue: RefundStatus.unknown,
            ),
          ),
          amount: $checkedConvert(
            'amount',
            (v) => Money.fromJson(v as Map<String, dynamic>),
          ),
          reason: $checkedConvert('reason', (v) => v as String?),
          decisionReason: $checkedConvert(
            'decision_reason',
            (v) => v as String?,
          ),
          requestedAt: $checkedConvert(
            'requested_at',
            (v) => _$JsonConverterFromJson<String, DateTime>(
              v,
              const UtcDateTimeConverter().fromJson,
            ),
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'decisionReason': 'decision_reason',
        'requestedAt': 'requested_at',
      },
    );

Map<String, dynamic> _$BookingRefundToJson(_BookingRefund instance) =>
    <String, dynamic>{
      'id': instance.id,
      'status': _$RefundStatusEnumMap[instance.status]!,
      'amount': instance.amount.toJson(),
      'reason': instance.reason,
      'decision_reason': instance.decisionReason,
      'requested_at': _$JsonConverterToJson<String, DateTime>(
        instance.requestedAt,
        const UtcDateTimeConverter().toJson,
      ),
    };

const _$RefundStatusEnumMap = {
  RefundStatus.requested: 'requested',
  RefundStatus.approved: 'approved',
  RefundStatus.rejected: 'rejected',
  RefundStatus.processed: 'processed',
  RefundStatus.failed: 'failed',
  RefundStatus.unknown: 'unknown',
};

Value? _$JsonConverterFromJson<Json, Value>(
  Object? json,
  Value? Function(Json json) fromJson,
) => json == null ? null : fromJson(json as Json);

Json? _$JsonConverterToJson<Json, Value>(
  Value? value,
  Json? Function(Value value) toJson,
) => value == null ? null : toJson(value);
