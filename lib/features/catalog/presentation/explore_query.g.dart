// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'explore_query.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// What the customer is looking for in the Explore tab.

@ProviderFor(ExploreQuery)
final exploreQueryProvider = ExploreQueryProvider._();

/// What the customer is looking for in the Explore tab.
final class ExploreQueryProvider
    extends $NotifierProvider<ExploreQuery, ListingQuery> {
  /// What the customer is looking for in the Explore tab.
  ExploreQueryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'exploreQueryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$exploreQueryHash();

  @$internal
  @override
  ExploreQuery create() => ExploreQuery();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ListingQuery value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ListingQuery>(value),
    );
  }
}

String _$exploreQueryHash() => r'1ee522be28c13eef067fa07b8147706dad04942d';

/// What the customer is looking for in the Explore tab.

abstract class _$ExploreQuery extends $Notifier<ListingQuery> {
  ListingQuery build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ListingQuery, ListingQuery>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ListingQuery, ListingQuery>,
              ListingQuery,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
