// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pay_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Pays the booking [reference] on Stripe's page, in the phone's browser: the app never sees a
/// card. Coming back proves nothing. The payment counts once Stripe has told the agency, a few
/// seconds later (docs/API.md, *Payments*), so the booking is read until it shows.

@ProviderFor(PayController)
final payControllerProvider = PayControllerFamily._();

/// Pays the booking [reference] on Stripe's page, in the phone's browser: the app never sees a
/// card. Coming back proves nothing. The payment counts once Stripe has told the agency, a few
/// seconds later (docs/API.md, *Payments*), so the booking is read until it shows.
final class PayControllerProvider
    extends $NotifierProvider<PayController, PayState> {
  /// Pays the booking [reference] on Stripe's page, in the phone's browser: the app never sees a
  /// card. Coming back proves nothing. The payment counts once Stripe has told the agency, a few
  /// seconds later (docs/API.md, *Payments*), so the booking is read until it shows.
  PayControllerProvider._({
    required PayControllerFamily super.from,
    required (SignedIn, String) super.argument,
  }) : super(
         retry: null,
         name: r'payControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$payControllerHash();

  @override
  String toString() {
    return r'payControllerProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  PayController create() => PayController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PayState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PayState>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is PayControllerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$payControllerHash() => r'019cb6aad416c097c9218682896657fa45761760';

/// Pays the booking [reference] on Stripe's page, in the phone's browser: the app never sees a
/// card. Coming back proves nothing. The payment counts once Stripe has told the agency, a few
/// seconds later (docs/API.md, *Payments*), so the booking is read until it shows.

final class PayControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          PayController,
          PayState,
          PayState,
          PayState,
          (SignedIn, String)
        > {
  PayControllerFamily._()
    : super(
        retry: null,
        name: r'payControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Pays the booking [reference] on Stripe's page, in the phone's browser: the app never sees a
  /// card. Coming back proves nothing. The payment counts once Stripe has told the agency, a few
  /// seconds later (docs/API.md, *Payments*), so the booking is read until it shows.

  PayControllerProvider call(SignedIn session, String reference) =>
      PayControllerProvider._(argument: (session, reference), from: this);

  @override
  String toString() => r'payControllerProvider';
}

/// Pays the booking [reference] on Stripe's page, in the phone's browser: the app never sees a
/// card. Coming back proves nothing. The payment counts once Stripe has told the agency, a few
/// seconds later (docs/API.md, *Payments*), so the booking is read until it shows.

abstract class _$PayController extends $Notifier<PayState> {
  late final _$args = ref.$arg as (SignedIn, String);
  SignedIn get session => _$args.$1;
  String get reference => _$args.$2;

  PayState build(SignedIn session, String reference);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<PayState, PayState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<PayState, PayState>,
              PayState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args.$1, _$args.$2));
  }
}
