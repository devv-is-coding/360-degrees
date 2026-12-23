// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'booking_attempts.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The bookings the customer sent without learning whether they went through, by what was sent.
/// Sending the same again uses the same key, also after leaving the form, so it is never booked
/// twice. Starts empty for each customer.

@ProviderFor(BookingAttempts)
final bookingAttemptsProvider = BookingAttemptsProvider._();

/// The bookings the customer sent without learning whether they went through, by what was sent.
/// Sending the same again uses the same key, also after leaving the form, so it is never booked
/// twice. Starts empty for each customer.
final class BookingAttemptsProvider
    extends
        $NotifierProvider<
          BookingAttempts,
          Map<String, (IdempotencyKey, DateTime)>
        > {
  /// The bookings the customer sent without learning whether they went through, by what was sent.
  /// Sending the same again uses the same key, also after leaving the form, so it is never booked
  /// twice. Starts empty for each customer.
  BookingAttemptsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'bookingAttemptsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$bookingAttemptsHash();

  @$internal
  @override
  BookingAttempts create() => BookingAttempts();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Map<String, (IdempotencyKey, DateTime)> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride:
          $SyncValueProvider<Map<String, (IdempotencyKey, DateTime)>>(value),
    );
  }
}

String _$bookingAttemptsHash() => r'958b308499f321f48a1f87ff8bb24e46ce97bb58';

/// The bookings the customer sent without learning whether they went through, by what was sent.
/// Sending the same again uses the same key, also after leaving the form, so it is never booked
/// twice. Starts empty for each customer.

abstract class _$BookingAttempts
    extends $Notifier<Map<String, (IdempotencyKey, DateTime)>> {
  Map<String, (IdempotencyKey, DateTime)> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              Map<String, (IdempotencyKey, DateTime)>,
              Map<String, (IdempotencyKey, DateTime)>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                Map<String, (IdempotencyKey, DateTime)>,
                Map<String, (IdempotencyKey, DateTime)>
              >,
              Map<String, (IdempotencyKey, DateTime)>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
