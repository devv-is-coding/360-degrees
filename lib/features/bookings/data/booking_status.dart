import 'package:json_annotation/json_annotation.dart';

/// Where a booking stands with the agency (docs/API.md, *Bookings*, `status`). One the app does
/// not know reads as [unknown].
@JsonEnum(fieldRename: FieldRename.snake)
enum BookingStatus { pending, approved, rejected, cancelled, expired, unknown }
