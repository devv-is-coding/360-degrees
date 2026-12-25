// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_download_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Where the Android app can be downloaded; null until it is published, and the page then says
/// it is coming soon. It is `download_page` in the agency's folder (README.md, *Releasing*).

@ProviderFor(appDownload)
final appDownloadProvider = AppDownloadProvider._();

/// Where the Android app can be downloaded; null until it is published, and the page then says
/// it is coming soon. It is `download_page` in the agency's folder (README.md, *Releasing*).

final class AppDownloadProvider extends $FunctionalProvider<Uri?, Uri?, Uri?>
    with $Provider<Uri?> {
  /// Where the Android app can be downloaded; null until it is published, and the page then says
  /// it is coming soon. It is `download_page` in the agency's folder (README.md, *Releasing*).
  AppDownloadProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appDownloadProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appDownloadHash();

  @$internal
  @override
  $ProviderElement<Uri?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Uri? create(Ref ref) {
    return appDownload(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Uri? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Uri?>(value),
    );
  }
}

String _$appDownloadHash() => r'7455f01a5e8518ad0e2ba1046123342d247b56f4';
