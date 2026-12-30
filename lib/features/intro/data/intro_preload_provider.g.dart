// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'intro_preload_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The opening animation to play, or null for none. `lib/main.dart` puts it in, so only the
/// customer app has one: not the landing page, nor tests of other things.

@ProviderFor(introPreload)
final introPreloadProvider = IntroPreloadProvider._();

/// The opening animation to play, or null for none. `lib/main.dart` puts it in, so only the
/// customer app has one: not the landing page, nor tests of other things.

final class IntroPreloadProvider
    extends $FunctionalProvider<IntroPreload?, IntroPreload?, IntroPreload?>
    with $Provider<IntroPreload?> {
  /// The opening animation to play, or null for none. `lib/main.dart` puts it in, so only the
  /// customer app has one: not the landing page, nor tests of other things.
  IntroPreloadProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'introPreloadProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$introPreloadHash();

  @$internal
  @override
  $ProviderElement<IntroPreload?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  IntroPreload? create(Ref ref) {
    return introPreload(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(IntroPreload? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<IntroPreload?>(value),
    );
  }
}

String _$introPreloadHash() => r'c44c00133c40cb13b26e0320867019f383aea4fc';
