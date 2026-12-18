import 'package:dgte_degrees/features/catalog/data/booking_question_type.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'booking_question.freezed.dart';
part 'booking_question.g.dart';

/// Something each booking line must answer (docs/API.md, *Catalog*, `booking_questions`).
/// [choices] is empty unless [type] is a choice.
@freezed
abstract class BookingQuestion with _$BookingQuestion {
  const factory BookingQuestion({
    required int id,
    required String label,
    @JsonKey(unknownEnumValue: BookingQuestionType.unknown)
    required BookingQuestionType type,
    required bool required,
    @Default(<String>[]) List<String> choices,
  }) = _BookingQuestion;

  factory BookingQuestion.fromJson(Map<String, Object?> json) =>
      _$BookingQuestionFromJson(json);
}
