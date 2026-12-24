// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'booking_code_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Keeps a code that works on screen for the booking [reference]: a new one comes shortly before
/// the old one ends, and one that has ended is never shown.

@ProviderFor(BookingCodeController)
final bookingCodeControllerProvider = BookingCodeControllerFamily._();

/// Keeps a code that works on screen for the booking [reference]: a new one comes shortly before
/// the old one ends, and one that has ended is never shown.
final class BookingCodeControllerProvider
    extends $NotifierProvider<BookingCodeController, BookingCodeState> {
  /// Keeps a code that works on screen for the booking [reference]: a new one comes shortly before
  /// the old one ends, and one that has ended is never shown.
  BookingCodeControllerProvider._({
    required BookingCodeControllerFamily super.from,
    required (SignedIn, String) super.argument,
  }) : super(
         retry: null,
         name: r'bookingCodeControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$bookingCodeControllerHash();

  @override
  String toString() {
    return r'bookingCodeControllerProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  BookingCodeController create() => BookingCodeController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BookingCodeState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BookingCodeState>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is BookingCodeControllerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$bookingCodeControllerHash() =>
    r'e02cce726170df0abc0d3ce4d9f0f404161baa11';

/// Keeps a code that works on screen for the booking [reference]: a new one comes shortly before
/// the old one ends, and one that has ended is never shown.

final class BookingCodeControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          BookingCodeController,
          BookingCodeState,
          BookingCodeState,
          BookingCodeState,
          (SignedIn, String)
        > {
  BookingCodeControllerFamily._()
    : super(
        retry: null,
        name: r'bookingCodeControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Keeps a code that works on screen for the booking [reference]: a new one comes shortly before
  /// the old one ends, and one that has ended is never shown.

  BookingCodeControllerProvider call(SignedIn session, String reference) =>
      BookingCodeControllerProvider._(
        argument: (session, reference),
        from: this,
      );

  @override
  String toString() => r'bookingCodeControllerProvider';
}

/// Keeps a code that works on screen for the booking [reference]: a new one comes shortly before
/// the old one ends, and one that has ended is never shown.

abstract class _$BookingCodeController extends $Notifier<BookingCodeState> {
  late final _$args = ref.$arg as (SignedIn, String);
  SignedIn get session => _$args.$1;
  String get reference => _$args.$2;

  BookingCodeState build(SignedIn session, String reference);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<BookingCodeState, BookingCodeState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<BookingCodeState, BookingCodeState>,
              BookingCodeState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args.$1, _$args.$2));
  }
}
