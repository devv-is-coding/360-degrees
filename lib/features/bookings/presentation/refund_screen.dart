import 'package:dgte_degrees/app/router/app_route.dart';
import 'package:dgte_degrees/core/auth/session_state.dart';
import 'package:dgte_degrees/features/bookings/data/booking.dart';
import 'package:dgte_degrees/features/bookings/presentation/booking_provider.dart';
import 'package:dgte_degrees/features/bookings/presentation/customer_scope.dart';
import 'package:dgte_degrees/features/bookings/presentation/refund_form.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/widgets/async_value_view.dart';
import 'package:dgte_degrees/shared/widgets/message_view.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Asking for money back on the booking [reference].
class RefundScreen extends StatelessWidget {
  const RefundScreen({required this.reference, super.key});

  final String reference;

  @override
  Widget build(BuildContext context) => CustomerScope(
    isPersonal: true,
    builder: (context, session) =>
        _Refund(session: session, reference: reference),
  );
}

class _Refund extends ConsumerStatefulWidget {
  const _Refund({required this.session, required this.reference});

  final SignedIn session;
  final String reference;

  @override
  ConsumerState<_Refund> createState() => _RefundState();
}

class _RefundState extends ConsumerState<_Refund> {
  /// The booking the form started from: it stays while the booking is read again.
  Booking? _booking;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final provider = bookingProvider(widget.session, widget.reference);
    final booking = ref.watch(provider);
    final loaded = booking.value;
    if (loaded != null && loaded.canAskRefund) _booking ??= loaded;
    final started = _booking;
    if (started != null) {
      return RefundForm(
        booking: started,
        onFailed: () => ref.invalidate(provider),
        onSent: () {
          ref.invalidate(provider);
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(l10n.refundSent)));
          context.go(AppRoute.bookingPath(widget.reference));
        },
      );
    }
    return Scaffold(
      appBar: AppBar(title: Text(l10n.refundAsk)),
      body: AsyncValueView(
        value: booking,
        onRetry: () => ref.invalidate(provider),
        data: (_) => MessageView(
          icon: Icons.payments_outlined,
          message: l10n.refundNotNow,
        ),
      ),
    );
  }
}
