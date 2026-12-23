import 'package:dgte_degrees/core/auth/firebase_session_failure.dart';
import 'package:dgte_degrees/core/network/api_failure.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// How a screen sends something: once, however often the button is tapped, with [failure]
/// kept to show when it does not work.
mixin Submission<T extends ConsumerStatefulWidget> on ConsumerState<T> {
  /// Whether it is on its way: the button waits.
  bool get busy => _busy;
  bool _busy = false;

  /// Why the last try failed.
  Object? get failure => _failure;
  Object? _failure;

  /// Runs [send]; true once it worked. What goes wrong is shown, never thrown: an
  /// [ApiFailure], a [FirebaseSessionFailure], or the phone itself, such as a secure storage
  /// that cannot be written.
  Future<bool> run(Future<void> Function() send) async {
    if (_busy) return false;
    setState(() {
      _busy = true;
      _failure = null;
    });
    try {
      await send();
      return true;
    } on ApiFailure catch (e) {
      _failure = failureToShow(e);
    } on Exception catch (e) {
      _failure = e;
    } finally {
      _busy = false;
      if (mounted) setState(() {});
    }
    return false;
  }

  /// What of [failure] belongs in [Submission.failure]; null when it shows elsewhere.
  @protected
  Object? failureToShow(ApiFailure failure) => failure;

  /// Forgets the last failure.
  @protected
  void clearFailure() => setState(() => _failure = null);
}
