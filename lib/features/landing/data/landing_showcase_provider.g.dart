// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'landing_showcase_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The newest listing of each kind: their photos and the review to quote, for the landing page.

@ProviderFor(landingShowcase)
final landingShowcaseProvider = LandingShowcaseProvider._();

/// The newest listing of each kind: their photos and the review to quote, for the landing page.

final class LandingShowcaseProvider
    extends
        $FunctionalProvider<
          AsyncValue<LandingShowcase>,
          LandingShowcase,
          FutureOr<LandingShowcase>
        >
    with $FutureModifier<LandingShowcase>, $FutureProvider<LandingShowcase> {
  /// The newest listing of each kind: their photos and the review to quote, for the landing page.
  LandingShowcaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'landingShowcaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$landingShowcaseHash();

  @$internal
  @override
  $FutureProviderElement<LandingShowcase> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<LandingShowcase> create(Ref ref) {
    return landingShowcase(ref);
  }
}

String _$landingShowcaseHash() => r'b812197c70bdd7843167f428169d418b7246da20';
