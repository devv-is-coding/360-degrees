import 'package:json_annotation/json_annotation.dart';

/// The kind of answer a booking question takes (docs/API.md, *Catalog*). One the app does not
/// know reads as [unknown].
@JsonEnum(fieldRename: FieldRename.snake)
enum BookingQuestionType {
  shortText,
  longText,
  number,
  yesNo,
  date,
  choice,
  unknown,
}
