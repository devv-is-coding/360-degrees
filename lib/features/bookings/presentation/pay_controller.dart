import 'package:dgte_degrees/core/auth/session_state.dart';
import 'package:dgte_degrees/core/links/link_launcher_provider.dart';
import 'package:dgte_degrees/core/network/api_failure.dart';
import 'package:dgte_degrees/features/bookings/data/bookings_repository_provider.dart';
import 'package:dgte_degrees/features/bookings/presentation/booking_provider.dart';
import 'package:dgte_degrees/features/bookings/presentation/pay_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'pay_controller.g.dart';

/// Pays the booking [reference] on Stripe's page, in the phone's browser: the app never sees a
/// card. Coming back proves nothing. The payment counts once Stripe has told the agency, a few
/// seconds later (docs/API.md, *Payments*), so the booking is read until it shows.
@riverpod
class PayController extends _$PayController {
  /// How long to wait before each look, about half a minute in all.
  static const List<int> _waits = [0, 3, 4, 6, 8, 10];

  /// Tells one check from the next: a new one ends the last.
  int _round = 0;

  @override
  PayState build(SignedIn session, String reference) =>
      const PayState(PayStep.idle);

  Future<void> pay() async {
    if (state.step == PayStep.opening) return;
    _round++;
    state = const PayState(PayStep.opening);
    PayState result;
    try {
      final page = await ref
          .read(bookingsRepositoryProvider)
          .paymentLink(reference);
      final opened = await ref.read(linkLauncherProvider)(page);
      result = opened
          ? const PayState(PayStep.away)
          : const PayState(PayStep.idle, pageFailed: true);
    } on ApiFailure catch (failure) {
      result = PayState(PayStep.idle, failure: failure);
    } on Exception {
      // Not a page of Stripe's, or a phone that cannot open it.
      result = const PayState(PayStep.idle, pageFailed: true);
    }
    if (!ref.mounted) return;
    state = result;
    if (result.failure case ApiRefusal(code: 'nothing_to_pay')) {
      ref.invalidate(bookingProvider(session, reference));
    }
  }

  /// The customer is back in the app: looks for the payment, if they were at the page.
  Future<void> returned() async {
    if (state.step != PayStep.away) return;
    final round = ++_round;
    final booking = bookingProvider(session, reference);
    final before = ref.read(booking).value?.amountPaid.amountMinor ?? 0;
    state = const PayState(PayStep.checking);
    for (final wait in _waits) {
      await Future<void>.delayed(Duration(seconds: wait));
      if (!ref.mounted || round != _round) return;
      ref.invalidate(booking);
      int? paid;
      try {
        paid = (await ref.read(booking.future)).amountPaid.amountMinor;
      } on ApiFailure {
        // Perhaps the next look works.
      }
      if (!ref.mounted || round != _round) return;
      if (paid != null && paid > before) {
        state = const PayState(PayStep.arrived);
        return;
      }
    }
    state = const PayState(PayStep.late);
  }
}
