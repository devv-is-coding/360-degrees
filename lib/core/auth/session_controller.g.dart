// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The customer's session on this device: restored from the [TokenStore] at launch, set by a
/// sign-in, and wiped by a sign-out or by the API refusing the token (`401 unauthenticated`).
///
/// Providers that hold one customer's data watch this provider, so a sign-out rebuilds them
/// empty and nothing of the previous customer stays on screen.

@ProviderFor(SessionController)
final sessionControllerProvider = SessionControllerProvider._();

/// The customer's session on this device: restored from the [TokenStore] at launch, set by a
/// sign-in, and wiped by a sign-out or by the API refusing the token (`401 unauthenticated`).
///
/// Providers that hold one customer's data watch this provider, so a sign-out rebuilds them
/// empty and nothing of the previous customer stays on screen.
final class SessionControllerProvider
    extends $AsyncNotifierProvider<SessionController, SessionState> {
  /// The customer's session on this device: restored from the [TokenStore] at launch, set by a
  /// sign-in, and wiped by a sign-out or by the API refusing the token (`401 unauthenticated`).
  ///
  /// Providers that hold one customer's data watch this provider, so a sign-out rebuilds them
  /// empty and nothing of the previous customer stays on screen.
  SessionControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sessionControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sessionControllerHash();

  @$internal
  @override
  SessionController create() => SessionController();
}

String _$sessionControllerHash() => r'81ff32b458cf7e0a42eed080caf2d973d6415b0b';

/// The customer's session on this device: restored from the [TokenStore] at launch, set by a
/// sign-in, and wiped by a sign-out or by the API refusing the token (`401 unauthenticated`).
///
/// Providers that hold one customer's data watch this provider, so a sign-out rebuilds them
/// empty and nothing of the previous customer stays on screen.

abstract class _$SessionController extends $AsyncNotifier<SessionState> {
  FutureOr<SessionState> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<SessionState>, SessionState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<SessionState>, SessionState>,
              AsyncValue<SessionState>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
