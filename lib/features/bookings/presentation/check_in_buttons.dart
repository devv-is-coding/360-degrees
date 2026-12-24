import 'package:dgte_degrees/app/router/app_route.dart';
import 'package:dgte_degrees/core/app_config/app_config_provider.dart';
import 'package:dgte_degrees/core/app_config/feature.dart';
import 'package:dgte_degrees/core/time/today_provider.dart';
import 'package:dgte_degrees/features/bookings/data/booking.dart';
import 'package:dgte_degrees/features/bookings/data/booking_group.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/widgets/write_action_gate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// The ways to check in on a [booking]: scanning a tour's stops, and showing a hotel the
/// booking's own code. Put it only where [isNeeded].
class CheckInButtons extends StatelessWidget {
  const CheckInButtons({required this.booking, super.key});

  final Booking booking;

  /// Whether [booking] can be checked in to and is not over.
  static bool isNeeded(WidgetRef ref, Booking booking) =>
      (booking.canScanStops || booking.canShowCode) &&
      ref.watch(hasFeatureProvider(Feature.qrCheckIn)) &&
      BookingGroup.of(booking, ref.watch(todayProvider)) ==
          BookingGroup.upcoming;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    void showCode() => context.go(AppRoute.bookingCodePath(booking.reference));
    const codeIcon = Icon(Icons.qr_code_2);
    final codeLabel = Text(l10n.checkInShow);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 8,
      children: [
        if (booking.canScanStops)
          WriteActionGate(
            onPressed: () =>
                context.go(AppRoute.scanStopPath(booking.reference)),
            builder: (context, onPressed) => FilledButton.icon(
              onPressed: onPressed,
              icon: const Icon(Icons.qr_code_scanner),
              label: Text(l10n.checkInScan),
            ),
          ),
        if (booking.canShowCode)
          booking.canScanStops
              ? OutlinedButton.icon(
                  onPressed: showCode,
                  icon: codeIcon,
                  label: codeLabel,
                )
              : FilledButton.icon(
                  onPressed: showCode,
                  icon: codeIcon,
                  label: codeLabel,
                ),
      ],
    );
  }
}
