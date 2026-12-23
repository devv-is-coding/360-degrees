// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'firebase_session_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The customer's Firebase session. `lib/main.dart` puts the real one in; it is not named here
/// so that the landing page, which shares `lib/core`, never carries Firebase Auth.

@ProviderFor(firebaseSession)
final firebaseSessionProvider = FirebaseSessionProvider._();

/// The customer's Firebase session. `lib/main.dart` puts the real one in; it is not named here
/// so that the landing page, which shares `lib/core`, never carries Firebase Auth.

final class FirebaseSessionProvider
    extends
        $FunctionalProvider<FirebaseSession, FirebaseSession, FirebaseSession>
    with $Provider<FirebaseSession> {
  /// The customer's Firebase session. `lib/main.dart` puts the real one in; it is not named here
  /// so that the landing page, which shares `lib/core`, never carries Firebase Auth.
  FirebaseSessionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'firebaseSessionProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$firebaseSessionHash();

  @$internal
  @override
  $ProviderElement<FirebaseSession> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  FirebaseSession create(Ref ref) {
    return firebaseSession(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FirebaseSession value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FirebaseSession>(value),
    );
  }
}

String _$firebaseSessionHash() => r'f250eadc3bde835fdd5ba1f8b97e89a9807448c1';
