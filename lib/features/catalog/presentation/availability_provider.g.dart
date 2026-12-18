// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'availability_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// What is left of each option of the listing [slug] for the nights from [from] up to [to].

@ProviderFor(availability)
final availabilityProvider = AvailabilityFamily._();

/// What is left of each option of the listing [slug] for the nights from [from] up to [to].

final class AvailabilityProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<OptionStock>>,
          List<OptionStock>,
          FutureOr<List<OptionStock>>
        >
    with
        $FutureModifier<List<OptionStock>>,
        $FutureProvider<List<OptionStock>> {
  /// What is left of each option of the listing [slug] for the nights from [from] up to [to].
  AvailabilityProvider._({
    required AvailabilityFamily super.from,
    required (String, CalendarDate, CalendarDate) super.argument,
  }) : super(
         retry: null,
         name: r'availabilityProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$availabilityHash();

  @override
  String toString() {
    return r'availabilityProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<List<OptionStock>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<OptionStock>> create(Ref ref) {
    final argument = this.argument as (String, CalendarDate, CalendarDate);
    return availability(ref, argument.$1, argument.$2, argument.$3);
  }

  @override
  bool operator ==(Object other) {
    return other is AvailabilityProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$availabilityHash() => r'9a93ea166146962511b0f0c4952756ec4dadee47';

/// What is left of each option of the listing [slug] for the nights from [from] up to [to].

final class AvailabilityFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<List<OptionStock>>,
          (String, CalendarDate, CalendarDate)
        > {
  AvailabilityFamily._()
    : super(
        retry: null,
        name: r'availabilityProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// What is left of each option of the listing [slug] for the nights from [from] up to [to].

  AvailabilityProvider call(String slug, CalendarDate from, CalendarDate to) =>
      AvailabilityProvider._(argument: (slug, from, to), from: this);

  @override
  String toString() => r'availabilityProvider';
}
