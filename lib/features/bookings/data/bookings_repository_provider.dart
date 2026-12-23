import 'package:dgte_degrees/core/network/api_client_provider.dart';
import 'package:dgte_degrees/features/bookings/data/bookings_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'bookings_repository_provider.g.dart';

@Riverpod(keepAlive: true)
BookingsRepository bookingsRepository(Ref ref) =>
    BookingsRepository(ref.watch(apiClientProvider));
