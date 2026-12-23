import 'package:json_annotation/json_annotation.dart';

/// How far a booking is paid (docs/API.md, *Bookings*, `payment_status`). One the app does not
/// know reads as [unknown].
@JsonEnum(fieldRename: FieldRename.snake)
enum BookingPaymentStatus {
  unpaid,
  partiallyPaid,
  paid,
  refunded,
  partiallyRefunded,
  unknown,
}
