import 'package:json_annotation/json_annotation.dart';

/// How a payment was made (docs/API.md, *Payments*). One the app does not know reads as
/// [unknown].
@JsonEnum(fieldRename: FieldRename.snake)
enum PaymentMethod { cash, creditCard, stripe, bankTransfer, unknown }
