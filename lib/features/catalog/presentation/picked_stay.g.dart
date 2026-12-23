// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'picked_stay.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The nights picked for the listing [slug]. Kept while the app runs, so the ones picked on its
/// page are there on the booking form, also after signing in on the way. Signing out clears
/// them.

@ProviderFor(PickedStay)
final pickedStayProvider = PickedStayFamily._();

/// The nights picked for the listing [slug]. Kept while the app runs, so the ones picked on its
/// page are there on the booking form, also after signing in on the way. Signing out clears
/// them.
final class PickedStayProvider extends $NotifierProvider<PickedStay, Stay?> {
  /// The nights picked for the listing [slug]. Kept while the app runs, so the ones picked on its
  /// page are there on the booking form, also after signing in on the way. Signing out clears
  /// them.
  PickedStayProvider._({
    required PickedStayFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'pickedStayProvider',
         isAutoDispose: false,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$pickedStayHash();

  @override
  String toString() {
    return r'pickedStayProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  PickedStay create() => PickedStay();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Stay? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Stay?>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is PickedStayProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$pickedStayHash() => r'98c40accc4d62b50d5b1623b82e6a296da2871d3';

/// The nights picked for the listing [slug]. Kept while the app runs, so the ones picked on its
/// page are there on the booking form, also after signing in on the way. Signing out clears
/// them.

final class PickedStayFamily extends $Family
    with $ClassFamilyOverride<PickedStay, Stay?, Stay?, Stay?, String> {
  PickedStayFamily._()
    : super(
        retry: null,
        name: r'pickedStayProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: false,
      );

  /// The nights picked for the listing [slug]. Kept while the app runs, so the ones picked on its
  /// page are there on the booking form, also after signing in on the way. Signing out clears
  /// them.

  PickedStayProvider call(String slug) =>
      PickedStayProvider._(argument: slug, from: this);

  @override
  String toString() => r'pickedStayProvider';
}

/// The nights picked for the listing [slug]. Kept while the app runs, so the ones picked on its
/// page are there on the booking form, also after signing in on the way. Signing out clears
/// them.

abstract class _$PickedStay extends $Notifier<Stay?> {
  late final _$args = ref.$arg as String;
  String get slug => _$args;

  Stay? build(String slug);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<Stay?, Stay?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Stay?, Stay?>,
              Stay?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
