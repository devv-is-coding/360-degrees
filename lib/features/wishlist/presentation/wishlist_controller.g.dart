// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wishlist_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The listings saved by the customer signed in with [session], the last saved first.

@ProviderFor(WishlistController)
final wishlistControllerProvider = WishlistControllerFamily._();

/// The listings saved by the customer signed in with [session], the last saved first.
final class WishlistControllerProvider
    extends $AsyncNotifierProvider<WishlistController, List<ListingSummary>> {
  /// The listings saved by the customer signed in with [session], the last saved first.
  WishlistControllerProvider._({
    required WishlistControllerFamily super.from,
    required SignedIn super.argument,
  }) : super(
         retry: null,
         name: r'wishlistControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$wishlistControllerHash();

  @override
  String toString() {
    return r'wishlistControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  WishlistController create() => WishlistController();

  @override
  bool operator ==(Object other) {
    return other is WishlistControllerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$wishlistControllerHash() =>
    r'420062a452e7ac4bcec9d355188796759d7c1240';

/// The listings saved by the customer signed in with [session], the last saved first.

final class WishlistControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          WishlistController,
          AsyncValue<List<ListingSummary>>,
          List<ListingSummary>,
          FutureOr<List<ListingSummary>>,
          SignedIn
        > {
  WishlistControllerFamily._()
    : super(
        retry: null,
        name: r'wishlistControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The listings saved by the customer signed in with [session], the last saved first.

  WishlistControllerProvider call(SignedIn session) =>
      WishlistControllerProvider._(argument: session, from: this);

  @override
  String toString() => r'wishlistControllerProvider';
}

/// The listings saved by the customer signed in with [session], the last saved first.

abstract class _$WishlistController
    extends $AsyncNotifier<List<ListingSummary>> {
  late final _$args = ref.$arg as SignedIn;
  SignedIn get session => _$args;

  FutureOr<List<ListingSummary>> build(SignedIn session);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<List<ListingSummary>>, List<ListingSummary>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<ListingSummary>>,
                List<ListingSummary>
              >,
              AsyncValue<List<ListingSummary>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
