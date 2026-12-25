// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hero_photos_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The photos the landing page's hero shows in turn: those of the newest tours, as at the top of
/// the app's Explore.

@ProviderFor(heroPhotos)
final heroPhotosProvider = HeroPhotosProvider._();

/// The photos the landing page's hero shows in turn: those of the newest tours, as at the top of
/// the app's Explore.

final class HeroPhotosProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Uri>>,
          List<Uri>,
          FutureOr<List<Uri>>
        >
    with $FutureModifier<List<Uri>>, $FutureProvider<List<Uri>> {
  /// The photos the landing page's hero shows in turn: those of the newest tours, as at the top of
  /// the app's Explore.
  HeroPhotosProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'heroPhotosProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$heroPhotosHash();

  @$internal
  @override
  $FutureProviderElement<List<Uri>> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<List<Uri>> create(Ref ref) {
    return heroPhotos(ref);
  }
}

String _$heroPhotosHash() => r'bd8e6f4de95b23995b16ff58f3540b5d17f958ee';
