import 'package:dgte_degrees/app/router/app_route.dart';
import 'package:dgte_degrees/core/app_config/app_config_provider.dart';
import 'package:dgte_degrees/core/auth/session_state.dart';
import 'package:dgte_degrees/core/network/api_failure.dart';
import 'package:dgte_degrees/core/time/format_moment.dart';
import 'package:dgte_degrees/features/check_in/presentation/checked_in_view.dart';
import 'package:dgte_degrees/features/check_in/presentation/scan_controller.dart';
import 'package:dgte_degrees/features/check_in/presentation/scan_state.dart';
import 'package:dgte_degrees/features/check_in/presentation/stop_scanner_provider.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/widgets/async_value_view.dart';
import 'package:dgte_degrees/shared/widgets/content_width.dart';
import 'package:dgte_degrees/shared/widgets/customer_scope.dart';
import 'package:dgte_degrees/shared/widgets/message_view.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Checking in on the booking [reference] at a tour's stop, by scanning the code on the guide's
/// phone.
class ScanStopScreen extends StatelessWidget {
  const ScanStopScreen({required this.reference, super.key});

  final String reference;

  @override
  Widget build(BuildContext context) => CustomerScope(
    isPersonal: true,
    builder: (context, session) => Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context).checkInTitle)),
      body: _ScanStop(session: session, reference: reference),
    ),
  );
}

class _ScanStop extends ConsumerWidget {
  const _ScanStop({required this.session, required this.reference});

  final SignedIn session;
  final String reference;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final provider = scanControllerProvider(session, reference);
    final state = ref.watch(provider);
    void back() => context.go(AppRoute.bookingPath(reference));
    if (ref.watch(agencyReadOnlyProvider) && state is! ScanCheckedIn) {
      final agency = ref.watch(appConfigProvider).value?.agency;
      return MessageView(
        icon: Icons.info_outline,
        message: agency?.notice ?? l10n.readOnlyFallback,
        actionLabel: l10n.checkInBack,
        onAction: back,
      );
    }
    final controller = ref.read(provider.notifier);
    switch (state) {
      case ScanLooking():
        return Column(
          children: [
            Expanded(
              child: ref.watch(stopScannerProvider)(onCode: controller.found),
            ),
            SafeArea(
              top: false,
              child: ContentWidth(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  child: Text(
                    l10n.checkInScanHint,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ),
              ),
            ),
          ],
        );
      case ScanSending():
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const CircularProgressIndicator(),
                const SizedBox(height: 20),
                Semantics(
                  liveRegion: true,
                  child: Text(
                    l10n.checkInSending,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ),
              ],
            ),
          ),
        );
      case ScanFailed(:final failure, :final reason, :final wayOn):
        final (label, action) = switch (wayOn) {
          ScanWayOn.scanAgain => (l10n.checkInScanAgain, controller.scanAgain),
          ScanWayOn.sendAgain => (l10n.retry, controller.sendAgain),
          ScanWayOn.none => (l10n.checkInBack, back),
        };
        return MessageView(
          icon: failure is ApiNetworkFailure
              ? Icons.cloud_off_outlined
              : Icons.error_outline,
          // What the agency says about a code can also be that they are checked in already.
          title: wayOn == ScanWayOn.scanAgain ? null : l10n.checkInFailed,
          message: reason ?? AsyncValueView.failureMessage(failure, l10n),
          announce: true,
          actionLabel: label,
          onAction: action,
        );
      case ScanCheckedIn(:final checkIn):
        return CheckedInView(
          reference: reference,
          message: l10n.checkInDoneAt(
            checkIn.stop,
            formatMoment(
              checkIn.checkedInAt,
              Localizations.localeOf(context).toString(),
            ),
          ),
        );
    }
  }
}
