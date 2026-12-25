// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dio_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The configured [Dio] behind [ApiClient]: the agency's API base, JSON, bounded timeouts,
/// the app key, the session token, the 429 and server error policies, and in debug the dev
/// connection and a call log. Nothing outside `lib/core/network` uses it directly.

@ProviderFor(dio)
final dioProvider = DioProvider._();

/// The configured [Dio] behind [ApiClient]: the agency's API base, JSON, bounded timeouts,
/// the app key, the session token, the 429 and server error policies, and in debug the dev
/// connection and a call log. Nothing outside `lib/core/network` uses it directly.

final class DioProvider extends $FunctionalProvider<Dio, Dio, Dio>
    with $Provider<Dio> {
  /// The configured [Dio] behind [ApiClient]: the agency's API base, JSON, bounded timeouts,
  /// the app key, the session token, the 429 and server error policies, and in debug the dev
  /// connection and a call log. Nothing outside `lib/core/network` uses it directly.
  DioProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dioProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dioHash();

  @$internal
  @override
  $ProviderElement<Dio> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Dio create(Ref ref) {
    return dio(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Dio value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Dio>(value),
    );
  }
}

String _$dioHash() => r'799b58d9a128a0ef10117d95189db85e9631a058';
