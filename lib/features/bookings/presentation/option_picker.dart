import 'dart:math' as math;

import 'package:dgte_degrees/app/theme/app_component_themes.dart';
import 'package:dgte_degrees/features/bookings/data/booking_line_request.dart';
import 'package:dgte_degrees/features/bookings/presentation/booking_draft.dart';
import 'package:dgte_degrees/features/bookings/presentation/day_button.dart';
import 'package:dgte_degrees/features/bookings/presentation/question_field.dart';
import 'package:dgte_degrees/features/catalog/data/listing.dart';
import 'package:dgte_degrees/features/catalog/data/listing_option.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_stock.dart';
import 'package:dgte_degrees/features/catalog/presentation/option_tile.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/forms/count_buttons.dart';
import 'package:dgte_degrees/shared/forms/count_field.dart';
import 'package:dgte_degrees/shared/forms/form_check.dart';
import 'package:dgte_degrees/shared/forms/form_submission.dart';
import 'package:material_ui/material_ui.dart';

/// One [option] on the booking form: how many, and once there are any, who comes and the
/// listing's questions. [nameOf] gives what the API calls a field of this option in its errors.
class OptionPicker extends StatelessWidget {
  const OptionPicker({
    required this.form,
    required this.listing,
    required this.option,
    required this.stock,
    required this.draft,
    required this.nameOf,
    required this.live,
    required this.onChanged,
    super.key,
  });

  final FormSubmission form;
  final Listing listing;
  final ListingOption option;
  final ListingStock stock;
  final BookingDraft draft;
  final String Function(String field) nameOf;
  final bool live;
  final ValueChanged<BookingDraft> onChanged;

  /// The fields of a line this shows together, below the counters.
  static const List<String> fields = [
    'option_id',
    'quantity',
    'starts_on',
    'ends_on',
    'adults',
    'kids',
  ];

  void _change(BookingDraft draft) {
    for (final field in fields) {
      form.edited(nameOf(field));
    }
    onChanged(draft);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final id = option.id;
    final quantity = draft.quantity(id);
    final left = stock.of(id)?.left;
    final most = math.min(
      left ?? BookingLineRequest.maxQuantity,
      BookingLineRequest.maxQuantity,
    );
    final scheme = Theme.of(context).colorScheme;
    final isPicked = quantity > 0;
    final spoken = '${l10n.bookQuantity}, ${option.name}';
    void count(int value) => _change(draft.withQuantity(id, value));
    return DecoratedBox(
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(appCardRadius),
        border: Border.all(
          color: isPicked ? scheme.primary : scheme.outlineVariant,
          width: isPicked ? 1.5 : 1,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            OptionTile(
              option: option,
              stock: stock.of(id),
              nights: stock.stay?.nights,
              action: isPicked
                  ? CountButtons(
                      spoken: spoken,
                      value: quantity,
                      max: most,
                      onChanged: count,
                    )
                  : Tooltip(
                      message: l10n.bookMore(spoken),
                      child: OutlinedButton(
                        onPressed: most > 0 ? () => count(1) : null,
                        child: Text(l10n.bookAdd),
                      ),
                    ),
            ),
            if (quantity > most)
              Text(
                l10n.bookOnlyLeft(most),
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            if (quantity > 0) ...[
              if (BookingDraft.hasGuests(option)) ...[
                const Divider(height: 24),
                CountField(
                  label: l10n.bookAdults,
                  of: option.name,
                  value: draft.adults(listing, id),
                  min: 1,
                  max: draft.maxAdults(listing, id),
                  onChanged: (value) => _change(draft.withAdults(id, value)),
                ),
                if (draft.maxKids(listing, id) > 0) ...[
                  const SizedBox(height: 8),
                  CountField(
                    label: l10n.bookKids,
                    of: option.name,
                    value: draft.kids(listing, id),
                    max: draft.maxKids(listing, id),
                    onChanged: (value) => _change(draft.withKids(id, value)),
                  ),
                ],
              ],
              if (BookingDraft.needsDay(listing, option)) ...[
                const SizedBox(height: 16),
                DayButton(
                  day: draft.day(id),
                  onPicked: (day) => _change(draft.withDay(id, day)),
                ),
              ],
              FormCheck(
                live: live,
                check: () {
                  if (BookingDraft.needsDay(listing, option) &&
                      draft.day(id) == null) {
                    return l10n.bookDayRequired;
                  }
                  final errors = {
                    for (final field in fields)
                      ?form.serverError(nameOf(field)),
                  };
                  return errors.isEmpty ? null : errors.join('\n');
                },
              ),
              for (final question in listing.bookingQuestions)
                Padding(
                  padding: const EdgeInsets.only(top: 16),
                  child: QuestionField(
                    form: form,
                    nameOf: () => nameOf('answers.${question.id}'),
                    question: question,
                    answer: draft.answer(id, question.id),
                    onChanged: (answer) =>
                        onChanged(draft.withAnswer(id, question.id, answer)),
                  ),
                ),
            ],
          ],
        ),
      ),
    );
  }
}
