import 'dart:convert';

import 'package:dgte_degrees/app/router/app_route.dart';
import 'package:dgte_degrees/core/app_config/app_config_provider.dart';
import 'package:dgte_degrees/core/app_config/feature.dart';
import 'package:dgte_degrees/core/network/api_failure.dart';
import 'package:dgte_degrees/features/bookings/data/booking.dart';
import 'package:dgte_degrees/features/bookings/data/booking_line_request.dart';
import 'package:dgte_degrees/features/bookings/data/bookings_repository_provider.dart';
import 'package:dgte_degrees/features/bookings/presentation/booking_attempts.dart';
import 'package:dgte_degrees/features/bookings/presentation/booking_bar.dart';
import 'package:dgte_degrees/features/bookings/presentation/booking_draft.dart';
import 'package:dgte_degrees/features/bookings/presentation/option_picker.dart';
import 'package:dgte_degrees/features/catalog/data/listing.dart';
import 'package:dgte_degrees/features/catalog/data/option_availability.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_row.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_stock.dart';
import 'package:dgte_degrees/features/catalog/presentation/stay_button.dart';
import 'package:dgte_degrees/features/catalog/presentation/stock_progress.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/forms/form_check.dart';
import 'package:dgte_degrees/shared/forms/form_submission.dart';
import 'package:dgte_degrees/shared/forms/submission.dart';
import 'package:dgte_degrees/shared/widgets/content_width.dart';
import 'package:dgte_degrees/shared/widgets/read_only_banner.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Books options of one [listing], then opens the booking. Sending it again after it failed
/// uses the same key as long as it asks for the same ([BookingAttempts]), so it can never be
/// booked twice.
class BookingForm extends ConsumerStatefulWidget {
  const BookingForm({required this.listing, super.key});

  final Listing listing;

  @override
  ConsumerState<BookingForm> createState() => _BookingFormState();
}

class _BookingFormState extends ConsumerState<BookingForm>
    with Submission, FormSubmission {
  late BookingDraft _draft;

  /// Whether the customer has tried to send it: from then on what is wrong follows their edits.
  bool _tried = false;

  /// The options in the order last sent, which is how the API's errors number them.
  List<int> _sent = const [];

  Listing get _listing => widget.listing;

  @override
  void initState() {
    super.initState();
    final options = _listing.options;
    // With one thing to book, coming here means wanting it.
    _draft = options.length == 1
        ? const BookingDraft().withQuantity(options.single.id, 1)
        : const BookingDraft();
  }

  @override
  Set<String> get fieldNames => {
    for (final id in _sent) ...[
      for (final field in OptionPicker.fields) _name(id, field),
      for (final question in _listing.bookingQuestions)
        _name(id, 'answers.${question.id}'),
    ],
  };

  /// What the API calls [field] of the option [optionId]; one that was not sent has no errors.
  String _name(int optionId, String field) =>
      'lines.${_sent.indexOf(optionId)}.$field';

  Future<void> _send(ListingStock stock) async {
    if (busy) return;
    final lines = _draft.toLines(_listing, stock.stay);
    final attempt = jsonEncode([for (final line in lines) line.toJson()]);
    final attempts = ref.read(bookingAttemptsProvider.notifier);
    setState(() => _tried = true);
    late Booking booked;
    final done = await submit(() async {
      _sent = [for (final line in lines) line.optionId];
      try {
        booked = await ref
            .read(bookingsRepositoryProvider)
            .book(lines, attempts.open(attempt));
        attempts.settle(attempt);
      } on Object catch (failure) {
        if (!BookingAttempts.isUnsure(failure)) attempts.settle(attempt);
        rethrow;
      }
    });
    if (!mounted) return;
    if (!done) {
      if (failure case ApiRefusal(code: 'option_unavailable')) {
        stock.refresh?.call();
      }
      return;
    }
    final messenger = ScaffoldMessenger.of(context);
    final sent = AppLocalizations.of(context).bookSent;
    final router = GoRouter.of(context);
    // First back to the listing, and one frame for Explore to take that in: it must not keep
    // the form that was sent.
    router.go(AppRoute.listingPath(_listing.summary.slug));
    await WidgetsBinding.instance.endOfFrame;
    router.go(AppRoute.bookingPath(booked.reference));
    messenger.showSnackBar(SnackBar(content: Text(sent)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final summary = _listing.summary;
    final stock = ListingStock.watch(ref, _listing);
    final options = [
      for (final option in _listing.options)
        if (option.availability != OptionAvailability.unknown) option,
    ];
    final paysByCard = ref.watch(hasFeatureProvider(Feature.stripePayments));
    return PopScope(
      canPop: !busy,
      child: Scaffold(
        appBar: AppBar(title: Text(l10n.bookAction)),
        bottomNavigationBar: BookingBar(
          total: _draft.total(_listing, stock.stay),
          failure: failure,
          busy: busy,
          onSend: () => _send(stock),
        ),
        body: SafeArea(
          top: false,
          bottom: false,
          child: Column(
            children: [
              const ReadOnlyBanner(),
              Expanded(
                child: SingleChildScrollView(
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  padding: const EdgeInsets.only(top: 8, bottom: 32),
                  child: ContentWidth(
                    // What is being sent stays as it was sent.
                    child: AbsorbPointer(
                      absorbing: busy,
                      child: Form(
                        key: formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            ListingRow(listing: summary),
                            const SizedBox(height: 16),
                            if (_listing.has(OptionAvailability.nightly)) ...[
                              StayButton(
                                slug: summary.slug,
                                stay: stock.stay,
                                label: l10n.bookNights,
                              ),
                              FormCheck(
                                live: _tried,
                                check: () =>
                                    stock.stay == null &&
                                        _draft
                                            .chosen(_listing)
                                            .any(
                                              (option) =>
                                                  option.availability ==
                                                  OptionAvailability.nightly,
                                            )
                                    ? l10n.bookNightsRequired
                                    : null,
                              ),
                              const SizedBox(height: 12),
                            ],
                            StockProgress(stock: stock),
                            FormCheck(
                              live: _tried,
                              check: () =>
                                  switch (_draft.chosen(_listing).length) {
                                    0 => l10n.bookNothingPicked,
                                    > BookingLineRequest.maxLines =>
                                      l10n.bookTooManyOptions(
                                        BookingLineRequest.maxLines,
                                      ),
                                    _ => null,
                                  },
                            ),
                            for (final (i, option) in options.indexed) ...[
                              if (i > 0) const SizedBox(height: 12),
                              OptionPicker(
                                key: ValueKey(option.id),
                                form: this,
                                listing: _listing,
                                option: option,
                                stock: stock,
                                draft: _draft,
                                nameOf: (field) => _name(option.id, field),
                                live: _tried,
                                onChanged: (draft) =>
                                    setState(() => _draft = draft),
                              ),
                            ],
                            const SizedBox(height: 16),
                            Text(
                              paysByCard
                                  ? l10n.bookPayNote
                                  : l10n.bookPayAtAgencyNote,
                              style: text.bodyMedium,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
