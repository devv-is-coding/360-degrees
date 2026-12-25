// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'google_sign_in_available_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Whether this build offers Google sign-in: built with `--dart-define=GOOGLE_SIGN_IN=true`,
/// as `tool/build_release.sh` does once the Firebase project knows the key the app is signed
/// with (README.md, *Google sign-in*). Android only for now: iOS needs its own setup on a Mac.

@ProviderFor(googleSignInAvailable)
final googleSignInAvailableProvider = GoogleSignInAvailableProvider._();

/// Whether this build offers Google sign-in: built with `--dart-define=GOOGLE_SIGN_IN=true`,
/// as `tool/build_release.sh` does once the Firebase project knows the key the app is signed
/// with (README.md, *Google sign-in*). Android only for now: iOS needs its own setup on a Mac.

final class GoogleSignInAvailableProvider
    extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  /// Whether this build offers Google sign-in: built with `--dart-define=GOOGLE_SIGN_IN=true`,
  /// as `tool/build_release.sh` does once the Firebase project knows the key the app is signed
  /// with (README.md, *Google sign-in*). Android only for now: iOS needs its own setup on a Mac.
  GoogleSignInAvailableProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'googleSignInAvailableProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$googleSignInAvailableHash();

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    return googleSignInAvailable(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$googleSignInAvailableHash() =>
    r'b4192a2ce5e56387333cbf9700ad8a1a6fece152';
