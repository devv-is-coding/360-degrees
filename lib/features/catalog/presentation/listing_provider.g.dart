// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'listing_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// One listing's whole page.

@ProviderFor(listing)
final listingProvider = ListingFamily._();

/// One listing's whole page.

final class ListingProvider
    extends $FunctionalProvider<AsyncValue<Listing>, Listing, FutureOr<Listing>>
    with $FutureModifier<Listing>, $FutureProvider<Listing> {
  /// One listing's whole page.
  ListingProvider._({
    required ListingFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'listingProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$listingHash();

  @override
  String toString() {
    return r'listingProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Listing> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Listing> create(Ref ref) {
    final argument = this.argument as String;
    return listing(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ListingProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$listingHash() => r'220b9f4f241c01dcc6964da95e09445bac4ac993';

/// One listing's whole page.

final class ListingFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Listing>, String> {
  ListingFamily._()
    : super(
        retry: null,
        name: r'listingProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// One listing's whole page.

  ListingProvider call(String slug) =>
      ListingProvider._(argument: slug, from: this);

  @override
  String toString() => r'listingProvider';
}
