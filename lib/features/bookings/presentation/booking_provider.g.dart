// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'booking_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The booking [reference] of the customer signed in with [session].

@ProviderFor(booking)
final bookingProvider = BookingFamily._();

/// The booking [reference] of the customer signed in with [session].

final class BookingProvider
    extends $FunctionalProvider<AsyncValue<Booking>, Booking, FutureOr<Booking>>
    with $FutureModifier<Booking>, $FutureProvider<Booking> {
  /// The booking [reference] of the customer signed in with [session].
  BookingProvider._({
    required BookingFamily super.from,
    required (SignedIn, String) super.argument,
  }) : super(
         retry: null,
         name: r'bookingProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$bookingHash();

  @override
  String toString() {
    return r'bookingProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<Booking> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Booking> create(Ref ref) {
    final argument = this.argument as (SignedIn, String);
    return booking(ref, argument.$1, argument.$2);
  }

  @override
  bool operator ==(Object other) {
    return other is BookingProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$bookingHash() => r'2c8024395e9bd957f6b965d264d56dd9296e0936';

/// The booking [reference] of the customer signed in with [session].

final class BookingFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Booking>, (SignedIn, String)> {
  BookingFamily._()
    : super(
        retry: null,
        name: r'bookingProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The booking [reference] of the customer signed in with [session].

  BookingProvider call(SignedIn session, String reference) =>
      BookingProvider._(argument: (session, reference), from: this);

  @override
  String toString() => r'bookingProvider';
}
