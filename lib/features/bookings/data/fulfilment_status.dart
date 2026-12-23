import 'package:json_annotation/json_annotation.dart';

/// Whether the trip or stay has happened (docs/API.md, *Bookings*, `fulfilment_status`). One the
/// app does not know reads as [unknown].
@JsonEnum(fieldRename: FieldRename.snake)
enum FulfilmentStatus { notStarted, checkedIn, completed, noShow, unknown }
