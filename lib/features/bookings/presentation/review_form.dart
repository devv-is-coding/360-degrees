import 'package:dgte_degrees/features/bookings/data/booking.dart';
import 'package:dgte_degrees/features/bookings/data/bookings_repository_provider.dart';
import 'package:dgte_degrees/features/bookings/presentation/booking_text.dart';
import 'package:dgte_degrees/features/bookings/presentation/star_picker.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/forms/app_text_field.dart';
import 'package:dgte_degrees/shared/forms/form_check.dart';
import 'package:dgte_degrees/shared/forms/form_failure.dart';
import 'package:dgte_degrees/shared/forms/form_page.dart';
import 'package:dgte_degrees/shared/forms/form_submission.dart';
import 'package:dgte_degrees/shared/forms/submission.dart';
import 'package:dgte_degrees/shared/forms/submit_button.dart';
import 'package:dgte_degrees/shared/widgets/write_action_gate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Rates what [booking] was for, with words if the customer likes.
class ReviewForm extends ConsumerStatefulWidget {
  const ReviewForm({required this.booking, required this.onSent, super.key});

  final Booking booking;

  /// Gets the slug of the listing the review went to.
  final ValueChanged<String> onSent;

  @override
  ConsumerState<ReviewForm> createState() => _ReviewFormState();
}

class _ReviewFormState extends ConsumerState<ReviewForm>
    with Submission, FormSubmission {
  final _title = TextEditingController();
  final _content = TextEditingController();
  int? _rating;
  late String? _listing = _choices.length == 1 ? _choices.keys.single : null;

  /// Whether the customer has tried to send it.
  bool _tried = false;

  Map<String, String> get _choices => widget.booking.reviewChoices;

  @override
  Set<String> get fieldNames => const {'rating', 'title', 'content', 'listing'};

  @override
  void dispose() {
    _title.dispose();
    _content.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    String? listing;
    setState(() => _tried = true);
    await submit(
      () async => listing = await ref
          .read(bookingsRepositoryProvider)
          .review(
            widget.booking.reference,
            rating: _rating!,
            listing: _listing,
            title: _title.text.trim(),
            content: _content.text.trim(),
          ),
    );
    if (listing case final listing? when mounted) widget.onSent(listing);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final text = theme.textTheme;
    return PopScope(
      canPop: !busy,
      child: FormPage(
        formKey: formKey,
        title: l10n.reviewLeave,
        showNotice: true,
        children: [
          Text(
            // One left on sale is the only one it can be about.
            _choices.length == 1
                ? _choices.values.single
                : bookingTitle(widget.booking, l10n),
            textAlign: TextAlign.center,
            style: text.titleMedium,
          ),
          const SizedBox(height: 8),
          Semantics(
            header: true,
            child: Text(
              l10n.reviewQuestion,
              textAlign: TextAlign.center,
              style: text.headlineSmall,
            ),
          ),
          if (_choices.length > 1) ...[
            const SizedBox(height: 12),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 8,
              children: [
                for (final MapEntry(key: slug, value: name) in _choices.entries)
                  ChoiceChip(
                    label: Text(name),
                    selected: slug == _listing,
                    onSelected: (_) {
                      edited('listing');
                      setState(() => _listing = slug);
                    },
                  ),
              ],
            ),
          ],
          FormCheck(
            live: _tried,
            check: () =>
                serverError('listing') ??
                (_choices.length > 1 && _listing == null
                    ? l10n.reviewWhichRequired
                    : null),
          ),
          const SizedBox(height: 12),
          StarPicker(form: this, onPicked: (stars) => _rating = stars),
          const SizedBox(height: 24),
          AppTextField(
            form: this,
            name: 'title',
            label: l10n.reviewTitleField,
            controller: _title,
            maxLength: 100,
            capitalization: TextCapitalization.sentences,
          ),
          const SizedBox(height: 16),
          AppTextField(
            form: this,
            name: 'content',
            label: l10n.reviewContentField,
            controller: _content,
            maxLength: 5000,
            minLines: 3,
            maxLines: 8,
            capitalization: TextCapitalization.sentences,
          ),
          const SizedBox(height: 12),
          Text(
            l10n.reviewNote,
            style: text.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 24),
          FormFailure(failure: failure),
          WriteActionGate(
            onPressed: _send,
            builder: (context, onPressed) => SubmitButton(
              label: l10n.reviewSend,
              busy: busy,
              onPressed: onPressed,
            ),
          ),
        ],
      ),
    );
  }
}
