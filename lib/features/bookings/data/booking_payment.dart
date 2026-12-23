import 'package:dgte_degrees/core/money/money.dart';
import 'package:dgte_degrees/core/time/utc_time.dart';
import 'package:dgte_degrees/features/bookings/data/payment_method.dart';
import 'package:dgte_degrees/features/bookings/data/payment_state.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'booking_payment.freezed.dart';
part 'booking_payment.g.dart';

/// One payment on a booking (docs/API.md, *Payments*). [paidAt] is null until it arrives.
@freezed
abstract class BookingPayment with _$BookingPayment {
  const factory BookingPayment({
    required String reference,
    required Money amount,
    @JsonKey(unknownEnumValue: PaymentMethod.unknown)
    required PaymentMethod method,
    @JsonKey(unknownEnumValue: PaymentState.unknown)
    required PaymentState status,
    @UtcDateTimeConverter() required DateTime? paidAt,
  }) = _BookingPayment;

  factory BookingPayment.fromJson(Map<String, Object?> json) =>
      _$BookingPaymentFromJson(json);
}
