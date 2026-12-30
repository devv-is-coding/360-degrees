// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'uptodown_page_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The app's page on Uptodown; null when it isn't there. It is `uptodown_page` in the agency's
/// folder (README.md, *Releasing*).

@ProviderFor(uptodownPage)
final uptodownPageProvider = UptodownPageProvider._();

/// The app's page on Uptodown; null when it isn't there. It is `uptodown_page` in the agency's
/// folder (README.md, *Releasing*).

final class UptodownPageProvider extends $FunctionalProvider<Uri?, Uri?, Uri?>
    with $Provider<Uri?> {
  /// The app's page on Uptodown; null when it isn't there. It is `uptodown_page` in the agency's
  /// folder (README.md, *Releasing*).
  UptodownPageProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'uptodownPageProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$uptodownPageHash();

  @$internal
  @override
  $ProviderElement<Uri?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Uri? create(Ref ref) {
    return uptodownPage(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Uri? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Uri?>(value),
    );
  }
}

String _$uptodownPageHash() => r'be735102a2edfd26522d8f630c72306c3aadaa68';
