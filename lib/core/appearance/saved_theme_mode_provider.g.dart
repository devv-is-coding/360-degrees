// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'saved_theme_mode_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The choice the app started with. `main` reads it before the first frame, so the app never
/// opens in one mode and jumps to the other.

@ProviderFor(savedThemeMode)
final savedThemeModeProvider = SavedThemeModeProvider._();

/// The choice the app started with. `main` reads it before the first frame, so the app never
/// opens in one mode and jumps to the other.

final class SavedThemeModeProvider
    extends $FunctionalProvider<ThemeMode, ThemeMode, ThemeMode>
    with $Provider<ThemeMode> {
  /// The choice the app started with. `main` reads it before the first frame, so the app never
  /// opens in one mode and jumps to the other.
  SavedThemeModeProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'savedThemeModeProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$savedThemeModeHash();

  @$internal
  @override
  $ProviderElement<ThemeMode> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ThemeMode create(Ref ref) {
    return savedThemeMode(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ThemeMode value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ThemeMode>(value),
    );
  }
}

String _$savedThemeModeHash() => r'd2b368bbea040f9ecda0d70a04e9406d42082bd2';
