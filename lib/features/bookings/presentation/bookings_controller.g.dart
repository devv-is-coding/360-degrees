// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bookings_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The bookings of the customer signed in with [session], newest first, page by page.

@ProviderFor(BookingsController)
final bookingsControllerProvider = BookingsControllerFamily._();

/// The bookings of the customer signed in with [session], newest first, page by page.
final class BookingsControllerProvider
    extends $AsyncNotifierProvider<BookingsController, PagedFeed<Booking>> {
  /// The bookings of the customer signed in with [session], newest first, page by page.
  BookingsControllerProvider._({
    required BookingsControllerFamily super.from,
    required SignedIn super.argument,
  }) : super(
         retry: null,
         name: r'bookingsControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$bookingsControllerHash();

  @override
  String toString() {
    return r'bookingsControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  BookingsController create() => BookingsController();

  @override
  bool operator ==(Object other) {
    return other is BookingsControllerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$bookingsControllerHash() =>
    r'479ddb3b491405841091ad86b947509c731938a2';

/// The bookings of the customer signed in with [session], newest first, page by page.

final class BookingsControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          BookingsController,
          AsyncValue<PagedFeed<Booking>>,
          PagedFeed<Booking>,
          FutureOr<PagedFeed<Booking>>,
          SignedIn
        > {
  BookingsControllerFamily._()
    : super(
        retry: null,
        name: r'bookingsControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The bookings of the customer signed in with [session], newest first, page by page.

  BookingsControllerProvider call(SignedIn session) =>
      BookingsControllerProvider._(argument: session, from: this);

  @override
  String toString() => r'bookingsControllerProvider';
}

/// The bookings of the customer signed in with [session], newest first, page by page.

abstract class _$BookingsController extends $AsyncNotifier<PagedFeed<Booking>> {
  late final _$args = ref.$arg as SignedIn;
  SignedIn get session => _$args;

  FutureOr<PagedFeed<Booking>> build(SignedIn session);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<PagedFeed<Booking>>, PagedFeed<Booking>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<PagedFeed<Booking>>, PagedFeed<Booking>>,
              AsyncValue<PagedFeed<Booking>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
