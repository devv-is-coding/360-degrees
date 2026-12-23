// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'booking_payments_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The payments on the booking [reference] of the customer signed in with [session].

@ProviderFor(bookingPayments)
final bookingPaymentsProvider = BookingPaymentsFamily._();

/// The payments on the booking [reference] of the customer signed in with [session].

final class BookingPaymentsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<BookingPayment>>,
          List<BookingPayment>,
          FutureOr<List<BookingPayment>>
        >
    with
        $FutureModifier<List<BookingPayment>>,
        $FutureProvider<List<BookingPayment>> {
  /// The payments on the booking [reference] of the customer signed in with [session].
  BookingPaymentsProvider._({
    required BookingPaymentsFamily super.from,
    required (SignedIn, String) super.argument,
  }) : super(
         retry: null,
         name: r'bookingPaymentsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$bookingPaymentsHash();

  @override
  String toString() {
    return r'bookingPaymentsProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<List<BookingPayment>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<BookingPayment>> create(Ref ref) {
    final argument = this.argument as (SignedIn, String);
    return bookingPayments(ref, argument.$1, argument.$2);
  }

  @override
  bool operator ==(Object other) {
    return other is BookingPaymentsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$bookingPaymentsHash() => r'd62596dbe5b1c7a73497669ffce246f6a0fe827b';

/// The payments on the booking [reference] of the customer signed in with [session].

final class BookingPaymentsFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<List<BookingPayment>>,
          (SignedIn, String)
        > {
  BookingPaymentsFamily._()
    : super(
        retry: null,
        name: r'bookingPaymentsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The payments on the booking [reference] of the customer signed in with [session].

  BookingPaymentsProvider call(SignedIn session, String reference) =>
      BookingPaymentsProvider._(argument: (session, reference), from: this);

  @override
  String toString() => r'bookingPaymentsProvider';
}
