import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'google_sign_in_available_provider.g.dart';

/// Whether this build offers Google sign-in: built with `--dart-define=GOOGLE_SIGN_IN=true`,
/// as `tool/build_release.sh` does once the Firebase project knows the key the app is signed
/// with (README.md, *Google sign-in*). Android only for now: iOS needs its own setup on a Mac.
@Riverpod(keepAlive: true)
bool googleSignInAvailable(Ref ref) =>
    const bool.fromEnvironment('GOOGLE_SIGN_IN') &&
    !kIsWeb &&
    defaultTargetPlatform == TargetPlatform.android;
