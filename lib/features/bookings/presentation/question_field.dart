import 'package:dgte_degrees/core/time/calendar_date.dart';
import 'package:dgte_degrees/core/time/today_provider.dart';
import 'package:dgte_degrees/features/catalog/data/booking_question.dart';
import 'package:dgte_degrees/features/catalog/data/booking_question_type.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_dates.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/forms/form_submission.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// One of a listing's booking questions, answered the way its type asks. [nameOf] gives
/// what the API calls this answer in its errors, which depends on what was sent last.
/// [onChanged] gets the answer as the API takes it.
class QuestionField extends ConsumerWidget {
  const QuestionField({
    required this.form,
    required this.nameOf,
    required this.question,
    required this.answer,
    required this.onChanged,
    super.key,
  });

  final FormSubmission form;
  final ValueGetter<String> nameOf;
  final BookingQuestion question;
  final String? answer;
  final ValueChanged<String> onChanged;

  static const int _shortText = 255;
  static const int _longText = 2000;

  void _changed(String? answer) {
    form.edited(nameOf());
    onChanged(answer ?? '');
  }

  String? _check(String? answer, AppLocalizations l10n) {
    final given = (answer ?? '').trim();
    final serverError = form.serverError(nameOf());
    if (serverError != null) return serverError;
    if (given.isEmpty) {
      return question.required ? l10n.bookAnswerRequired : null;
    }
    if (question.type == BookingQuestionType.number &&
        num.tryParse(given) == null) {
      return l10n.bookAnswerNumber;
    }
    return null;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    String? check(String? answer) => _check(answer, l10n);
    final field = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Above the field, not inside it, where a long question would be cut off.
        Text(
          question.required
              ? question.label
              : l10n.bookOptional(question.label),
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        const SizedBox(height: 8),
        switch (question.type) {
          BookingQuestionType.yesNo => _YesNo(
            answer: answer,
            check: check,
            onChanged: _changed,
            canClear: !question.required,
          ),
          BookingQuestionType.date => _Date(
            answer: answer,
            check: check,
            onChanged: _changed,
            today: ref.watch(todayProvider),
            canClear: !question.required,
          ),
          BookingQuestionType.choice => DropdownButtonFormField<String>(
            initialValue: question.choices.contains(answer) ? answer : null,
            isExpanded: true,
            // As tall as a long answer needs.
            itemHeight: null,
            items: [
              if (!question.required)
                DropdownMenuItem(child: Text(l10n.bookNoAnswer)),
              for (final choice in question.choices)
                DropdownMenuItem(value: choice, child: Text(choice)),
            ],
            selectedItemBuilder: (context) => [
              if (!question.required) const SizedBox.shrink(),
              for (final choice in question.choices)
                Text(choice, overflow: TextOverflow.ellipsis),
            ],
            validator: check,
            onChanged: _changed,
            autovalidateMode: AutovalidateMode.onUserInteractionIfError,
          ),
          BookingQuestionType.shortText ||
          BookingQuestionType.longText ||
          BookingQuestionType.number ||
          BookingQuestionType.unknown => _text(check),
        },
      ],
    );
    return switch (question.type) {
      // Each answer is a button of its own.
      BookingQuestionType.yesNo || BookingQuestionType.date => Semantics(
        container: true,
        explicitChildNodes: true,
        child: field,
      ),
      _ => MergeSemantics(child: field),
    };
  }

  Widget _text(FormFieldValidator<String> check) {
    final long = question.type == BookingQuestionType.longText;
    final number = question.type == BookingQuestionType.number;
    return TextFormField(
      initialValue: answer,
      validator: check,
      onChanged: _changed,
      autovalidateMode: AutovalidateMode.onUserInteractionIfError,
      minLines: long ? 3 : 1,
      maxLines: long ? 6 : 1,
      keyboardType: long
          ? TextInputType.multiline
          : number
          ? const TextInputType.numberWithOptions(decimal: true, signed: true)
          : TextInputType.text,
      textCapitalization: TextCapitalization.sentences,
      inputFormatters: [
        LengthLimitingTextInputFormatter(long ? _longText : _shortText),
      ],
    );
  }
}

class _YesNo extends StatelessWidget {
  const _YesNo({
    required this.answer,
    required this.check,
    required this.onChanged,
    required this.canClear,
  });

  final String? answer;
  final FormFieldValidator<String> check;
  final ValueChanged<String?> onChanged;

  /// Whether tapping the answer given takes it back.
  final bool canClear;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return FormField<String>(
      initialValue: answer,
      validator: check,
      autovalidateMode: AutovalidateMode.onUserInteractionIfError,
      builder: (field) => _Decorated(
        error: field.errorText,
        child: Wrap(
          spacing: 8,
          children: [
            for (final (value, label) in [
              ('yes', l10n.bookYes),
              ('no', l10n.bookNo),
            ])
              ChoiceChip(
                label: Text(label),
                selected: field.value == value,
                onSelected: (isPicked) {
                  final given = isPicked || !canClear ? value : null;
                  onChanged(given);
                  field.didChange(given);
                },
              ),
          ],
        ),
      ),
    );
  }
}

class _Date extends StatelessWidget {
  const _Date({
    required this.answer,
    required this.check,
    required this.onChanged,
    required this.today,
    required this.canClear,
  });

  final String? answer;
  final FormFieldValidator<String> check;
  final ValueChanged<String?> onChanged;
  final CalendarDate today;
  final bool canClear;

  Future<void> _pick(FormFieldState<String> field) async {
    final given = field.value;
    final picked = await showDatePicker(
      context: field.context,
      initialDate: localDay(given == null ? today : CalendarDate.parse(given)),
      // A birthday or an expiry date: far either way.
      firstDate: DateTime(today.year - 120),
      lastDate: DateTime(today.year + 50, 12, 31),
    );
    if (picked == null || !field.mounted) return;
    final day = CalendarDate.fromDateTime(picked).toJson();
    onChanged(day);
    field.didChange(day);
  }

  @override
  Widget build(BuildContext context) => FormField<String>(
    initialValue: answer,
    validator: check,
    autovalidateMode: AutovalidateMode.onUserInteractionIfError,
    builder: (field) => _Decorated(
      error: field.errorText,
      child: Wrap(
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          OutlinedButton.icon(
            onPressed: () => _pick(field),
            icon: const Icon(Icons.calendar_today_outlined),
            label: Text(switch (field.value) {
              null => AppLocalizations.of(context).bookPickDate,
              final day => formatTripDates(
                CalendarDate.parse(day),
                null,
                Localizations.localeOf(context).toString(),
              ),
            }),
          ),
          if (canClear && field.value != null)
            IconButton(
              onPressed: () {
                onChanged(null);
                field.didChange(null);
              },
              tooltip: AppLocalizations.of(context).bookClearDate,
              icon: const Icon(Icons.close),
            ),
        ],
      ),
    ),
  );
}

/// A control that is not a text field, with its [error] below it as a text field shows one.
class _Decorated extends StatelessWidget {
  const _Decorated({required this.error, required this.child});

  final String? error;
  final Widget child;

  @override
  Widget build(BuildContext context) => InputDecorator(
    decoration: InputDecoration(
      errorText: error,
      filled: false,
      isDense: true,
      contentPadding: EdgeInsets.zero,
      border: InputBorder.none,
      enabledBorder: InputBorder.none,
      errorBorder: InputBorder.none,
    ),
    child: Align(alignment: AlignmentDirectional.centerStart, child: child),
  );
}
