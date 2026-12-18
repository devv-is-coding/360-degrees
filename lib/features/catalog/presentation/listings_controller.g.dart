// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'listings_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The listings a query asks for, page by page. Each query has its own, so an answer to an
/// earlier filter can never land in a later one's list.

@ProviderFor(ListingsController)
final listingsControllerProvider = ListingsControllerFamily._();

/// The listings a query asks for, page by page. Each query has its own, so an answer to an
/// earlier filter can never land in a later one's list.
final class ListingsControllerProvider
    extends $AsyncNotifierProvider<ListingsController, ListingFeed> {
  /// The listings a query asks for, page by page. Each query has its own, so an answer to an
  /// earlier filter can never land in a later one's list.
  ListingsControllerProvider._({
    required ListingsControllerFamily super.from,
    required ListingQuery super.argument,
  }) : super(
         retry: null,
         name: r'listingsControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$listingsControllerHash();

  @override
  String toString() {
    return r'listingsControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  ListingsController create() => ListingsController();

  @override
  bool operator ==(Object other) {
    return other is ListingsControllerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$listingsControllerHash() =>
    r'e88fa9c13b12d8fe17f29a38a54e2f2b5456e614';

/// The listings a query asks for, page by page. Each query has its own, so an answer to an
/// earlier filter can never land in a later one's list.

final class ListingsControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          ListingsController,
          AsyncValue<ListingFeed>,
          ListingFeed,
          FutureOr<ListingFeed>,
          ListingQuery
        > {
  ListingsControllerFamily._()
    : super(
        retry: null,
        name: r'listingsControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The listings a query asks for, page by page. Each query has its own, so an answer to an
  /// earlier filter can never land in a later one's list.

  ListingsControllerProvider call(ListingQuery query) =>
      ListingsControllerProvider._(argument: query, from: this);

  @override
  String toString() => r'listingsControllerProvider';
}

/// The listings a query asks for, page by page. Each query has its own, so an answer to an
/// earlier filter can never land in a later one's list.

abstract class _$ListingsController extends $AsyncNotifier<ListingFeed> {
  late final _$args = ref.$arg as ListingQuery;
  ListingQuery get query => _$args;

  FutureOr<ListingFeed> build(ListingQuery query);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<ListingFeed>, ListingFeed>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<ListingFeed>, ListingFeed>,
              AsyncValue<ListingFeed>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
