import 'package:dgte_degrees/core/auth/session_state.dart';
import 'package:dgte_degrees/features/bookings/data/booking.dart';
import 'package:dgte_degrees/features/bookings/data/bookings_repository_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'booking_provider.g.dart';

/// The booking [reference] of the customer signed in with [session].
@riverpod
Future<Booking> booking(Ref ref, SignedIn session, String reference) =>
    ref.watch(bookingsRepositoryProvider).booking(reference);
