import 'dart:async';
import 'dart:math' as math;

import 'package:dgte_degrees/core/auth/session_state.dart';
import 'package:dgte_degrees/core/device/keep_awake_provider.dart';
import 'package:dgte_degrees/features/bookings/data/booking.dart';
import 'package:dgte_degrees/features/bookings/data/booking_line.dart';
import 'package:dgte_degrees/features/bookings/data/fulfilment_status.dart';
import 'package:dgte_degrees/features/bookings/presentation/booking_provider.dart';
import 'package:dgte_degrees/features/catalog/data/listing_type.dart';
import 'package:dgte_degrees/features/check_in/data/booking_code.dart';
import 'package:dgte_degrees/features/check_in/presentation/booking_code_controller.dart';
import 'package:dgte_degrees/features/check_in/presentation/booking_code_state.dart';
import 'package:dgte_degrees/features/check_in/presentation/checked_in_view.dart';
import 'package:dgte_degrees/features/check_in/presentation/qr_code_view.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/widgets/async_value_view.dart';
import 'package:dgte_degrees/shared/widgets/content_width.dart';
import 'package:dgte_degrees/shared/widgets/customer_scope.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// The QR code of the booking [reference], for a hotel's staff to scan. The screen stays on
/// while it shows, and says so once they have.
class BookingCodeScreen extends StatelessWidget {
  const BookingCodeScreen({required this.reference, super.key});

  final String reference;

  @override
  Widget build(BuildContext context) => CustomerScope(
    isPersonal: true,
    builder: (context, session) =>
        _BookingCodePage(session: session, reference: reference),
  );
}

class _BookingCodePage extends ConsumerStatefulWidget {
  const _BookingCodePage({required this.session, required this.reference});

  final SignedIn session;
  final String reference;

  @override
  ConsumerState<_BookingCodePage> createState() => _BookingCodePageState();
}

class _BookingCodePageState extends ConsumerState<_BookingCodePage> {
  /// How often to look whether staff have scanned the code: only the API knows.
  static const Duration _lookEvery = Duration(seconds: 10);

  late final KeepAwake _keepAwake;
  late final AppLifecycleListener _lifecycle;
  late final Timer _look;

  bool _wasNotCheckedIn = false;
  bool _isCheckedIn = false;

  BookingProvider get _booking =>
      bookingProvider(widget.session, widget.reference);
  BookingCodeControllerProvider get _code =>
      bookingCodeControllerProvider(widget.session, widget.reference);

  @override
  void initState() {
    super.initState();
    _keepAwake = ref.read(keepAwakeProvider);
    _stayOn(on: true);
    // The booking's page has usually read it already.
    _wasNotCheckedIn =
        ref.read(_booking).value?.fulfilmentStatus ==
        FulfilmentStatus.notStarted;
    _look = Timer.periodic(_lookEvery, (_) {
      final state = WidgetsBinding.instance.lifecycleState;
      if (state == null || state == AppLifecycleState.resumed) {
        ref.invalidate(_booking);
      }
    });
    _lifecycle = AppLifecycleListener(
      onResume: () {
        if (_isCheckedIn) return;
        ref.invalidate(_booking);
        unawaited(ref.read(_code.notifier).renew());
      },
    );
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    _look.cancel();
    if (!_isCheckedIn) _stayOn(on: false);
    super.dispose();
  }

  /// A phone that cannot do this still shows the code.
  void _stayOn({required bool on}) => _keepAwake(on: on).ignore();

  void _follow(Booking booking) {
    if (_isCheckedIn) return;
    final isCheckedIn = switch (booking.fulfilmentStatus) {
      // It may have been to a tour before this screen opened: then the hotel is still to come.
      FulfilmentStatus.checkedIn => _wasNotCheckedIn || !booking.canShowCode,
      FulfilmentStatus.completed => true,
      FulfilmentStatus.notStarted ||
      FulfilmentStatus.noShow ||
      FulfilmentStatus.unknown => false,
    };
    if (booking.fulfilmentStatus == FulfilmentStatus.notStarted) {
      _wasNotCheckedIn = true;
    }
    if (!isCheckedIn) return;
    _look.cancel();
    _stayOn(on: false);
    setState(() => _isCheckedIn = true);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    ref.listen(_booking, (_, next) {
      if (next.value case final booking? when !next.isLoading) _follow(booking);
    });
    if (_isCheckedIn) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.checkInTitle)),
        body: CheckedInView(
          reference: widget.reference,
          message: l10n.checkInDoneStay,
        ),
      );
    }
    final booking = ref.watch(_booking).value;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.checkInTitle)),
      body: AsyncValueView<BookingCode>(
        value: switch (ref.watch(_code)) {
          BookingCodeState(:final code?) => AsyncData(code),
          BookingCodeState(:final failure?) => AsyncError(
            failure,
            StackTrace.empty,
          ),
          _ => const AsyncLoading(),
        },
        onRetry: () => ref.read(_code.notifier).renew(),
        data: (code) => _Code(
          code: code.code,
          stays: {
            for (final line in booking?.lines ?? const <BookingLine>[])
              if (line.type == ListingType.hotel) line.listingName,
          },
          reference: widget.reference,
        ),
      ),
    );
  }
}

class _Code extends StatelessWidget {
  const _Code({
    required this.code,
    required this.stays,
    required this.reference,
  });

  final String code;
  final Set<String> stays;
  final String reference;

  static const double _largest = 360;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final muted = theme.textTheme.bodyMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    return SingleChildScrollView(
      child: SafeArea(
        top: false,
        child: ContentWidth(
          child: Column(
            children: [
              const SizedBox(height: 16),
              for (final stay in stays)
                Text(
                  stay,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.headlineSmall,
                ),
              const SizedBox(height: 16),
              ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: math.min(
                    _largest,
                    MediaQuery.sizeOf(context).shortestSide,
                  ),
                ),
                child: QrCodeView(code: code, label: l10n.checkInCodeLabel),
              ),
              const SizedBox(height: 20),
              Text(
                l10n.checkInShowHint,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyLarge,
              ),
              const SizedBox(height: 8),
              Text(reference, textAlign: TextAlign.center, style: muted),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
