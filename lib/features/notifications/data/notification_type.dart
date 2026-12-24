import 'package:json_annotation/json_annotation.dart';

/// What a piece of news is about (docs/API.md, *Notifications*, `type`). One the app does not
/// know reads as [unknown]: plain news.
@JsonEnum(fieldRename: FieldRename.snake)
enum NotificationType {
  userRegistered,
  profileUpdated,
  bookingCreated,
  bookingApproved,
  bookingRejected,
  bookingCancelled,
  paymentReceived,
  paymentLinkGenerated,
  paymentFailed,
  invoiceSent,
  refundApproved,
  refundRejected,
  refundProcessed,
  passwordChanged,
  unknown,
}
