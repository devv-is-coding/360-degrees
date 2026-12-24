// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_router.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The app's router. It re-checks [appRedirect] whenever the app config or the session
/// changes, so a sign-out or a plan change moves the customer off a screen they can no
/// longer open.

@ProviderFor(appRouter)
final appRouterProvider = AppRouterProvider._();

/// The app's router. It re-checks [appRedirect] whenever the app config or the session
/// changes, so a sign-out or a plan change moves the customer off a screen they can no
/// longer open.

final class AppRouterProvider
    extends $FunctionalProvider<GoRouter, GoRouter, GoRouter>
    with $Provider<GoRouter> {
  /// The app's router. It re-checks [appRedirect] whenever the app config or the session
  /// changes, so a sign-out or a plan change moves the customer off a screen they can no
  /// longer open.
  AppRouterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appRouterProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appRouterHash();

  @$internal
  @override
  $ProviderElement<GoRouter> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  GoRouter create(Ref ref) {
    return appRouter(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GoRouter value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GoRouter>(value),
    );
  }
}

String _$appRouterHash() => r'511dabf04022c9c1ff44f7a426d035695cf17b42';
