import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'google_sign_in_available_provider.g.dart';

/// Whether this build offers Google sign-in: built with `--dart-define=GOOGLE_SIGN_IN=true`,
/// once the app's Android fingerprint is in the Firebase project (README.md). Android only for
/// now: iOS needs its own setup on a Mac.
@Riverpod(keepAlive: true)
bool googleSignInAvailable(Ref ref) =>
    const bool.fromEnvironment('GOOGLE_SIGN_IN') &&
    !kIsWeb &&
    defaultTargetPlatform == TargetPlatform.android;
