import 'package:dgte_degrees/app/router/app_route.dart';
import 'package:dgte_degrees/core/app_config/app_config_provider.dart';
import 'package:dgte_degrees/core/app_config/feature.dart';
import 'package:dgte_degrees/core/time/today_provider.dart';
import 'package:dgte_degrees/features/bookings/data/booking.dart';
import 'package:dgte_degrees/features/bookings/presentation/reviewed_bookings.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/widgets/write_action_gate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Opens the review form of a [booking]. Put it only where [isNeeded].
class ReviewButton extends StatelessWidget {
  const ReviewButton({required this.booking, super.key});

  final Booking booking;

  /// Whether to ask for a review of [booking]: it can have one, has none from this visit, and
  /// is not a stay still to come, which the API would let the customer review as well.
  static bool isNeeded(WidgetRef ref, Booking booking) {
    if (!booking.canReview || !ref.watch(hasFeatureProvider(Feature.reviews))) {
      return false;
    }
    final today = ref.watch(todayProvider);
    return !ref.watch(reviewedBookingsProvider).contains(booking.reference) &&
        booking.lines.every(
          (line) => !(line.startsOn != null && today.isBefore(line.startsOn!)),
        );
  }

  @override
  Widget build(BuildContext context) => WriteActionGate(
    onPressed: () => context.go(AppRoute.reviewPath(booking.reference)),
    builder: (context, onPressed) => OutlinedButton.icon(
      onPressed: onPressed,
      icon: const Icon(Icons.star_border),
      label: Text(AppLocalizations.of(context).reviewLeave),
    ),
  );
}
