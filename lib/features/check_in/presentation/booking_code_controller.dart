import 'dart:async';

import 'package:dgte_degrees/core/auth/session_state.dart';
import 'package:dgte_degrees/core/network/api_failure.dart';
import 'package:dgte_degrees/core/time/clock_provider.dart';
import 'package:dgte_degrees/features/check_in/data/booking_code.dart';
import 'package:dgte_degrees/features/check_in/data/check_in_repository_provider.dart';
import 'package:dgte_degrees/features/check_in/presentation/booking_code_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'booking_code_controller.g.dart';

/// Keeps a code that works on screen for the booking [reference]: a new one comes shortly before
/// the old one ends, and one that has ended is never shown.
@riverpod
class BookingCodeController extends _$BookingCodeController {
  /// A code lives ten minutes (docs/API.md, *Check-in*). What the phone's own clock makes of it
  /// is held within these, so a clock that is wrong neither asks without end nor keeps a dead one.
  static const Duration _longest = Duration(minutes: 10);
  static const Duration _shortest = Duration(minutes: 1);

  /// How long before the end to ask for the next.
  static const Duration _ahead = Duration(seconds: 30);

  /// How long to wait before asking again, when a renewal did not get through.
  static const Duration _retryEvery = Duration(seconds: 15);

  Timer? _renewal;
  Timer? _end;

  /// When the code on screen ends, by the phone's own clock. Timers stand still while the phone
  /// sleeps; its clock does not.
  DateTime? _endsAt;
  bool _isAsking = false;
  Object? _lastFailure;

  @override
  BookingCodeState build(SignedIn session, String reference) {
    ref.onDispose(_stopTimers);
    unawaited(_ask());
    return const BookingCodeState();
  }

  /// Asks for a fresh code. The one on screen stays until it comes, unless it has ended.
  Future<void> renew() async {
    final hasEnded = switch (_endsAt) {
      final endsAt? => !ref.read(clockProvider)().isBefore(endsAt),
      null => true,
    };
    if (state.code == null || hasEnded) {
      _stopTimers();
      state = const BookingCodeState();
    }
    if (_isAsking) return;
    await _ask();
  }

  Future<void> _ask() async {
    _isAsking = true;
    _lastFailure = null;
    try {
      final code = await ref
          .read(checkInRepositoryProvider)
          .bookingCode(reference);
      if (!ref.mounted) return;
      state = BookingCodeState(code: code);
      _startTimers(code);
    } on ApiFailure catch (failure) {
      if (!ref.mounted) return;
      _lastFailure = failure;
      // Only without a connection may the old one still work.
      if (state.code == null || failure is ApiRefusal) {
        _stopTimers();
        state = BookingCodeState(failure: failure);
      } else {
        _renewal?.cancel();
        _renewal = Timer(_retryEvery, renew);
      }
    } finally {
      _isAsking = false;
    }
  }

  void _startTimers(BookingCode code) {
    _stopTimers();
    final now = ref.read(clockProvider)();
    var left = code.expiresAt.difference(now);
    if (left > _longest) left = _longest;
    if (left < _shortest) left = _shortest;
    _endsAt = now.add(left);
    _renewal = Timer(left - _ahead, renew);
    _end = Timer(left, () {
      _stopTimers();
      state = BookingCodeState(failure: _lastFailure);
    });
  }

  void _stopTimers() {
    _renewal?.cancel();
    _end?.cancel();
    _endsAt = null;
  }
}
