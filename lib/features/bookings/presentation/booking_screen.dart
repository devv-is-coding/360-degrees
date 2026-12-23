import 'package:dgte_degrees/core/auth/session_state.dart';
import 'package:dgte_degrees/features/bookings/data/booking.dart';
import 'package:dgte_degrees/features/bookings/presentation/booking_details.dart';
import 'package:dgte_degrees/features/bookings/presentation/booking_payments_provider.dart';
import 'package:dgte_degrees/features/bookings/presentation/booking_provider.dart';
import 'package:dgte_degrees/features/bookings/presentation/bookings_controller.dart';
import 'package:dgte_degrees/features/bookings/presentation/customer_scope.dart';
import 'package:dgte_degrees/features/bookings/presentation/pay_controller.dart';
import 'package:dgte_degrees/features/bookings/presentation/pay_state.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/widgets/async_value_view.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// The booking [reference]. It is read again whenever the customer comes back to the app, by
/// then from Stripe's page or with the agency having decided.
class BookingScreen extends StatelessWidget {
  const BookingScreen({required this.reference, super.key});

  final String reference;

  @override
  Widget build(BuildContext context) => CustomerScope(
    isPersonal: true,
    builder: (context, session) => _BookingPage(
      key: ValueKey(reference),
      session: session,
      reference: reference,
    ),
  );
}

class _BookingPage extends ConsumerStatefulWidget {
  const _BookingPage({
    required this.session,
    required this.reference,
    super.key,
  });

  final SignedIn session;
  final String reference;

  @override
  ConsumerState<_BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends ConsumerState<_BookingPage> {
  late final AppLifecycleListener _lifecycle;

  /// The booking as cancelling it answered, until it has been read again.
  Booking? _cancelled;

  BookingProvider get _booking =>
      bookingProvider(widget.session, widget.reference);
  BookingPaymentsProvider get _payments =>
      bookingPaymentsProvider(widget.session, widget.reference);
  PayControllerProvider get _pay =>
      payControllerProvider(widget.session, widget.reference);

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(onResume: _resumed);
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  void _resumed() {
    if (ref.read(_pay).step == PayStep.away) {
      ref.read(_pay.notifier).returned();
    } else {
      _reload();
    }
  }

  void _reload() => ref.invalidate(_booking);

  void _showCancelled(Booking booking) {
    setState(() => _cancelled = booking);
    _keepInList(booking);
    _reload();
  }

  void _keepInList(Booking booking) {
    final list = bookingsControllerProvider(widget.session);
    if (ref.read(list.exists)) ref.read(list.notifier).replace(booking);
  }

  void _say(String message) =>
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(message)));

  Future<void> _refresh() async {
    ref.invalidate(_payments);
    _reload();
    try {
      await ref.read(_booking.future);
    } on Object catch (error) {
      if (!mounted || ref.read(_booking).value == null) return;
      _say(AsyncValueView.failureMessage(error, AppLocalizations.of(context)));
    }
  }

  @override
  Widget build(BuildContext context) {
    ref
      ..listen(_booking, (previous, next) {
        final booking = next.value;
        if (_cancelled != null && !next.isLoading && !next.hasError) {
          setState(() => _cancelled = null);
        }
        if (booking == null || booking == previous?.value) return;
        // What changed here changed in the list, and maybe through a payment.
        _keepInList(booking);
        if (previous?.value != null) ref.invalidate(_payments);
      })
      ..listen(_pay, (_, next) {
        if (next.step == PayStep.arrived) {
          _say(AppLocalizations.of(context).payArrived);
        }
      });
    final booking = ref.watch(_booking);
    final loaded = _cancelled ?? booking.value;
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context).bookingPageTitle),
      ),
      body: loaded == null
          ? AsyncValueView(
              value: booking,
              onRetry: _reload,
              data: (_) => const SizedBox.shrink(),
            )
          // A booking that loaded stays when reading it again fails.
          : RefreshIndicator(
              onRefresh: _refresh,
              child: BookingDetails(
                booking: loaded,
                payments: ref.watch(_payments),
                pay: ref.watch(_pay),
                onPay: ref.read(_pay.notifier).pay,
                onReload: _reload,
                onCancelled: _showCancelled,
                onReloadPayments: () => ref.invalidate(_payments),
              ),
            ),
    );
  }
}
