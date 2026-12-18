// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'booking_question.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BookingQuestion _$BookingQuestionFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_BookingQuestion', json, ($checkedConvert) {
      final val = _BookingQuestion(
        id: $checkedConvert('id', (v) => (v as num).toInt()),
        label: $checkedConvert('label', (v) => v as String),
        type: $checkedConvert(
          'type',
          (v) => $enumDecode(
            _$BookingQuestionTypeEnumMap,
            v,
            unknownValue: BookingQuestionType.unknown,
          ),
        ),
        required: $checkedConvert('required', (v) => v as bool),
        choices: $checkedConvert(
          'choices',
          (v) =>
              (v as List<dynamic>?)?.map((e) => e as String).toList() ??
              const <String>[],
        ),
      );
      return val;
    });

Map<String, dynamic> _$BookingQuestionToJson(_BookingQuestion instance) =>
    <String, dynamic>{
      'id': instance.id,
      'label': instance.label,
      'type': _$BookingQuestionTypeEnumMap[instance.type]!,
      'required': instance.required,
      'choices': instance.choices,
    };

const _$BookingQuestionTypeEnumMap = {
  BookingQuestionType.shortText: 'short_text',
  BookingQuestionType.longText: 'long_text',
  BookingQuestionType.number: 'number',
  BookingQuestionType.yesNo: 'yes_no',
  BookingQuestionType.date: 'date',
  BookingQuestionType.choice: 'choice',
  BookingQuestionType.unknown: 'unknown',
};
