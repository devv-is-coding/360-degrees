import 'package:json_annotation/json_annotation.dart';

/// Whether a payment arrived (docs/API.md, *Payments*, `status`). One the app does not know reads
/// as [unknown].
@JsonEnum(fieldRename: FieldRename.snake)
enum PaymentState {
  pending,
  succeeded,
  failed,
  refunded,
  partiallyRefunded,
  unknown,
}
