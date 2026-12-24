// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reviewed_bookings.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The references of the bookings the customer has reviewed since they opened the app. The API
/// does not say it of a booking yet (`frontend_needs.md`), so only these are known not to need
/// asking again.

@ProviderFor(ReviewedBookings)
final reviewedBookingsProvider = ReviewedBookingsProvider._();

/// The references of the bookings the customer has reviewed since they opened the app. The API
/// does not say it of a booking yet (`frontend_needs.md`), so only these are known not to need
/// asking again.
final class ReviewedBookingsProvider
    extends $NotifierProvider<ReviewedBookings, Set<String>> {
  /// The references of the bookings the customer has reviewed since they opened the app. The API
  /// does not say it of a booking yet (`frontend_needs.md`), so only these are known not to need
  /// asking again.
  ReviewedBookingsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'reviewedBookingsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$reviewedBookingsHash();

  @$internal
  @override
  ReviewedBookings create() => ReviewedBookings();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Set<String> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Set<String>>(value),
    );
  }
}

String _$reviewedBookingsHash() => r'd597e9bc31d40dfcf3f0b08513b7b00c89f41e3c';

/// The references of the bookings the customer has reviewed since they opened the app. The API
/// does not say it of a booking yet (`frontend_needs.md`), so only these are known not to need
/// asking again.

abstract class _$ReviewedBookings extends $Notifier<Set<String>> {
  Set<String> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<Set<String>, Set<String>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Set<String>, Set<String>>,
              Set<String>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
