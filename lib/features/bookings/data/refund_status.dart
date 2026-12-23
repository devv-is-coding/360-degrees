import 'package:json_annotation/json_annotation.dart';

/// Where a refund request stands (docs/API.md, *Refunds*). [failed] means it could not be paid out
/// yet: the agency still owes it. One the app does not know reads as [unknown].
@JsonEnum(fieldRename: FieldRename.snake)
enum RefundStatus { requested, approved, rejected, processed, failed, unknown }
