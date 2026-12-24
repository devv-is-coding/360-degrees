// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'booking.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Booking _$BookingFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_Booking',
  json,
  ($checkedConvert) {
    final val = _Booking(
      reference: $checkedConvert('reference', (v) => v as String),
      status: $checkedConvert(
        'status',
        (v) => $enumDecode(
          _$BookingStatusEnumMap,
          v,
          unknownValue: BookingStatus.unknown,
        ),
      ),
      paymentStatus: $checkedConvert(
        'payment_status',
        (v) => $enumDecode(
          _$BookingPaymentStatusEnumMap,
          v,
          unknownValue: BookingPaymentStatus.unknown,
        ),
      ),
      fulfilmentStatus: $checkedConvert(
        'fulfilment_status',
        (v) => $enumDecode(
          _$FulfilmentStatusEnumMap,
          v,
          unknownValue: FulfilmentStatus.unknown,
        ),
      ),
      reviewed: $checkedConvert('reviewed', (v) => v as bool? ?? false),
      rejectionReason: $checkedConvert('rejection_reason', (v) => v as String?),
      total: $checkedConvert(
        'total',
        (v) => Money.fromJson(v as Map<String, dynamic>),
      ),
      amountPaid: $checkedConvert(
        'amount_paid',
        (v) => Money.fromJson(v as Map<String, dynamic>),
      ),
      amountRefunded: $checkedConvert(
        'amount_refunded',
        (v) => Money.fromJson(v as Map<String, dynamic>),
      ),
      balance: $checkedConvert(
        'balance',
        (v) => Money.fromJson(v as Map<String, dynamic>),
      ),
      expiresAt: $checkedConvert(
        'expires_at',
        (v) => _$JsonConverterFromJson<String, DateTime>(
          v,
          const UtcDateTimeConverter().fromJson,
        ),
      ),
      createdAt: $checkedConvert(
        'created_at',
        (v) => const UtcDateTimeConverter().fromJson(v as String),
      ),
      lines: $checkedConvert(
        'lines',
        (v) => (v as List<dynamic>)
            .map((e) => BookingLine.fromJson(e as Map<String, dynamic>))
            .toList(),
      ),
      refunds: $checkedConvert(
        'refunds',
        (v) =>
            (v as List<dynamic>?)
                ?.map((e) => BookingRefund.fromJson(e as Map<String, dynamic>))
                .toList() ??
            const <BookingRefund>[],
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'paymentStatus': 'payment_status',
    'fulfilmentStatus': 'fulfilment_status',
    'rejectionReason': 'rejection_reason',
    'amountPaid': 'amount_paid',
    'amountRefunded': 'amount_refunded',
    'expiresAt': 'expires_at',
    'createdAt': 'created_at',
  },
);

Map<String, dynamic> _$BookingToJson(_Booking instance) => <String, dynamic>{
  'reference': instance.reference,
  'status': _$BookingStatusEnumMap[instance.status]!,
  'payment_status': _$BookingPaymentStatusEnumMap[instance.paymentStatus]!,
  'fulfilment_status': _$FulfilmentStatusEnumMap[instance.fulfilmentStatus]!,
  'reviewed': instance.reviewed,
  'rejection_reason': instance.rejectionReason,
  'total': instance.total.toJson(),
  'amount_paid': instance.amountPaid.toJson(),
  'amount_refunded': instance.amountRefunded.toJson(),
  'balance': instance.balance.toJson(),
  'expires_at': _$JsonConverterToJson<String, DateTime>(
    instance.expiresAt,
    const UtcDateTimeConverter().toJson,
  ),
  'created_at': const UtcDateTimeConverter().toJson(instance.createdAt),
  'lines': instance.lines.map((e) => e.toJson()).toList(),
  'refunds': instance.refunds.map((e) => e.toJson()).toList(),
};

const _$BookingStatusEnumMap = {
  BookingStatus.pending: 'pending',
  BookingStatus.approved: 'approved',
  BookingStatus.rejected: 'rejected',
  BookingStatus.cancelled: 'cancelled',
  BookingStatus.expired: 'expired',
  BookingStatus.unknown: 'unknown',
};

const _$BookingPaymentStatusEnumMap = {
  BookingPaymentStatus.unpaid: 'unpaid',
  BookingPaymentStatus.partiallyPaid: 'partially_paid',
  BookingPaymentStatus.paid: 'paid',
  BookingPaymentStatus.refunded: 'refunded',
  BookingPaymentStatus.partiallyRefunded: 'partially_refunded',
  BookingPaymentStatus.unknown: 'unknown',
};

const _$FulfilmentStatusEnumMap = {
  FulfilmentStatus.notStarted: 'not_started',
  FulfilmentStatus.checkedIn: 'checked_in',
  FulfilmentStatus.completed: 'completed',
  FulfilmentStatus.noShow: 'no_show',
  FulfilmentStatus.unknown: 'unknown',
};

Value? _$JsonConverterFromJson<Json, Value>(
  Object? json,
  Value? Function(Json json) fromJson,
) => json == null ? null : fromJson(json as Json);

Json? _$JsonConverterToJson<Json, Value>(
  Value? value,
  Json? Function(Value value) toJson,
) => value == null ? null : toJson(value);
