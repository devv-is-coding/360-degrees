import 'package:dgte_degrees/core/auth/session_state.dart';
import 'package:dgte_degrees/features/bookings/data/booking_payment.dart';
import 'package:dgte_degrees/features/bookings/data/bookings_repository_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'booking_payments_provider.g.dart';

/// The payments on the booking [reference] of the customer signed in with [session].
@riverpod
Future<List<BookingPayment>> bookingPayments(
  Ref ref,
  SignedIn session,
  String reference,
) => ref.watch(bookingsRepositoryProvider).payments(reference);
