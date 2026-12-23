import 'package:dgte_degrees/core/auth/session_state.dart';
import 'package:dgte_degrees/core/network/api_page.dart';
import 'package:dgte_degrees/features/bookings/data/booking.dart';
import 'package:dgte_degrees/features/bookings/data/bookings_repository_provider.dart';
import 'package:dgte_degrees/shared/paging/paged_feed.dart';
import 'package:dgte_degrees/shared/paging/paged_notifier.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'bookings_controller.g.dart';

/// The bookings of the customer signed in with [session], newest first, page by page.
@riverpod
class BookingsController extends _$BookingsController
    with PagedNotifier<Booking> {
  @override
  Future<PagedFeed<Booking>> build(SignedIn session) async {
    final page = await ref.watch(bookingsRepositoryProvider).bookings();
    return PagedFeed<Booking>(idOf: (booking) => booking.reference)
        .withPage(page);
  }

  @override
  Future<ApiPage<Booking>> fetchMore(Uri next) =>
      ref.read(bookingsRepositoryProvider).more(next);

  /// Takes in [booking] as it is now. One that is not in the list yet has the list read again.
  void replace(Booking booking) {
    final feed = state.value;
    if (feed == null) return;
    if (feed.has(booking)) {
      state = AsyncData(feed.replacing(booking));
    } else {
      ref.invalidateSelf();
    }
  }
}
