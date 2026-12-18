// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'newest_of_each_type_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The newest listing of each kind the agency sells, for the web landing page: a card each in
/// its trips section.

@ProviderFor(newestOfEachType)
final newestOfEachTypeProvider = NewestOfEachTypeProvider._();

/// The newest listing of each kind the agency sells, for the web landing page: a card each in
/// its trips section.

final class NewestOfEachTypeProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<ListingSummary>>,
          List<ListingSummary>,
          FutureOr<List<ListingSummary>>
        >
    with
        $FutureModifier<List<ListingSummary>>,
        $FutureProvider<List<ListingSummary>> {
  /// The newest listing of each kind the agency sells, for the web landing page: a card each in
  /// its trips section.
  NewestOfEachTypeProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'newestOfEachTypeProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$newestOfEachTypeHash();

  @$internal
  @override
  $FutureProviderElement<List<ListingSummary>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<ListingSummary>> create(Ref ref) {
    return newestOfEachType(ref);
  }
}

String _$newestOfEachTypeHash() => r'810758b24a6ee6d80be6075df61ae00e889c257a';
