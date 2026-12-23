import 'dart:async';

import 'package:dgte_degrees/core/time/clock_provider.dart';
import 'package:dgte_degrees/core/time/format_moment.dart';
import 'package:dgte_degrees/features/bookings/presentation/hold_ring.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// How long a booking is still held for the customer, counted down by the minute, on a ring
/// that empties with it. Calls [onOver] when the time runs out, and every minute after that
/// until the booking is let go.
class HoldCountdown extends ConsumerStatefulWidget {
  const HoldCountdown({
    required this.from,
    required this.until,
    required this.onOver,
    super.key,
  });

  /// When the hold began.
  final DateTime from;

  final DateTime until;
  final VoidCallback onOver;

  @override
  ConsumerState<HoldCountdown> createState() => _HoldCountdownState();
}

class _HoldCountdownState extends ConsumerState<HoldCountdown> {
  static const Duration _minute = Duration(minutes: 1);

  Timer? _timer;

  Duration get _left => widget.until.difference(ref.read(clockProvider)());

  @override
  void initState() {
    super.initState();
    _wait();
  }

  @override
  void didUpdateWidget(HoldCountdown oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.until != widget.until) _wait();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  /// Sleeps until the minutes shown change.
  void _wait() {
    _timer?.cancel();
    final left = _left;
    if (left <= Duration.zero) {
      _timer = Timer.periodic(_minute, (_) => widget.onOver());
      return;
    }
    _timer = Timer(
      Duration(
        microseconds: left.inMicroseconds % _minute.inMicroseconds,
        seconds: 1,
      ),
      () {
        setState(() {});
        if (_left <= Duration.zero) widget.onOver();
        _wait();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final left = _left;
    if (left <= Duration.zero) {
      return Text(l10n.bookingHoldOver, style: text.bodyMedium);
    }
    final minutes = left.inMinutes % 60;
    final whole = widget.until.difference(widget.from);
    return MergeSemantics(
      child: Row(
        children: [
          HoldRing(
            left: whole > Duration.zero
                ? (left.inSeconds / whole.inSeconds).clamp(0, 1).toDouble()
                : 0,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(switch (left) {
                  Duration(:final inDays) when inDays > 0 =>
                    l10n.bookingDaysLeft(inDays, left.inHours % 24),
                  Duration(:final inHours) when inHours > 0 =>
                    l10n.bookingHoursLeft(inHours, minutes),
                  _ when minutes > 0 => l10n.bookingMinutesLeft(minutes),
                  _ => l10n.bookingMomentsLeft,
                }, style: text.titleMedium),
                Text(
                  l10n.bookingHeldUntil(
                    formatMoment(
                      widget.until,
                      Localizations.localeOf(context).toString(),
                    ),
                  ),
                  style: text.bodyMedium,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
