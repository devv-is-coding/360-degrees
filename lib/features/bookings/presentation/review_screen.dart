import 'package:dgte_degrees/app/router/app_route.dart';
import 'package:dgte_degrees/core/auth/session_state.dart';
import 'package:dgte_degrees/features/bookings/data/booking.dart';
import 'package:dgte_degrees/features/bookings/presentation/booking_provider.dart';
import 'package:dgte_degrees/features/bookings/presentation/bookings_controller.dart';
import 'package:dgte_degrees/features/bookings/presentation/review_form.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_provider.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/widgets/async_value_view.dart';
import 'package:dgte_degrees/shared/widgets/customer_scope.dart';
import 'package:dgte_degrees/shared/widgets/message_view.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Reviewing what the booking [reference] was for.
class ReviewScreen extends StatelessWidget {
  const ReviewScreen({required this.reference, super.key});

  final String reference;

  @override
  Widget build(BuildContext context) => CustomerScope(
    isPersonal: true,
    builder: (context, session) =>
        _Review(session: session, reference: reference),
  );
}

class _Review extends ConsumerStatefulWidget {
  const _Review({required this.session, required this.reference});

  final SignedIn session;
  final String reference;

  @override
  ConsumerState<_Review> createState() => _ReviewState();
}

class _ReviewState extends ConsumerState<_Review> {
  /// The booking the form started from: it stays while the booking is read again.
  Booking? _booking;

  void _sent(String listing) {
    final l10n = AppLocalizations.of(context);
    final bookings = bookingsControllerProvider(widget.session);
    if (_booking case final booking? when ref.read(bookings.exists)) {
      ref.read(bookings.notifier).replace(booking.copyWith(reviewed: true));
    }
    ref
      ..invalidate(bookingProvider(widget.session, widget.reference))
      ..invalidate(listingProvider(listing));
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(l10n.reviewSent)));
    context.go(AppRoute.bookingPath(widget.reference));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final provider = bookingProvider(widget.session, widget.reference);
    final booking = ref.watch(provider);
    final loaded = booking.value;
    if (loaded != null && loaded.canReview) _booking ??= loaded;
    if (_booking case final booking?) {
      return ReviewForm(booking: booking, onSent: _sent);
    }
    return Scaffold(
      appBar: AppBar(title: Text(l10n.reviewLeave)),
      body: AsyncValueView(
        value: booking,
        onRetry: () => ref.invalidate(provider),
        data: (_) =>
            MessageView(icon: Icons.star_border, message: l10n.reviewNotNow),
      ),
    );
  }
}
