// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'booking_payment.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BookingPayment _$BookingPaymentFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_BookingPayment', json, ($checkedConvert) {
      final val = _BookingPayment(
        reference: $checkedConvert('reference', (v) => v as String),
        amount: $checkedConvert(
          'amount',
          (v) => Money.fromJson(v as Map<String, dynamic>),
        ),
        method: $checkedConvert(
          'method',
          (v) => $enumDecode(
            _$PaymentMethodEnumMap,
            v,
            unknownValue: PaymentMethod.unknown,
          ),
        ),
        status: $checkedConvert(
          'status',
          (v) => $enumDecode(
            _$PaymentStateEnumMap,
            v,
            unknownValue: PaymentState.unknown,
          ),
        ),
        paidAt: $checkedConvert(
          'paid_at',
          (v) => _$JsonConverterFromJson<String, DateTime>(
            v,
            const UtcDateTimeConverter().fromJson,
          ),
        ),
      );
      return val;
    }, fieldKeyMap: const {'paidAt': 'paid_at'});

Map<String, dynamic> _$BookingPaymentToJson(_BookingPayment instance) =>
    <String, dynamic>{
      'reference': instance.reference,
      'amount': instance.amount.toJson(),
      'method': _$PaymentMethodEnumMap[instance.method]!,
      'status': _$PaymentStateEnumMap[instance.status]!,
      'paid_at': _$JsonConverterToJson<String, DateTime>(
        instance.paidAt,
        const UtcDateTimeConverter().toJson,
      ),
    };

const _$PaymentMethodEnumMap = {
  PaymentMethod.cash: 'cash',
  PaymentMethod.creditCard: 'credit_card',
  PaymentMethod.stripe: 'stripe',
  PaymentMethod.bankTransfer: 'bank_transfer',
  PaymentMethod.unknown: 'unknown',
};

const _$PaymentStateEnumMap = {
  PaymentState.pending: 'pending',
  PaymentState.succeeded: 'succeeded',
  PaymentState.failed: 'failed',
  PaymentState.refunded: 'refunded',
  PaymentState.partiallyRefunded: 'partially_refunded',
  PaymentState.unknown: 'unknown',
};

Value? _$JsonConverterFromJson<Json, Value>(
  Object? json,
  Value? Function(Json json) fromJson,
) => json == null ? null : fromJson(json as Json);

Json? _$JsonConverterToJson<Json, Value>(
  Value? value,
  Json? Function(Value value) toJson,
) => value == null ? null : toJson(value);
