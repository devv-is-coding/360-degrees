import 'package:dgte_degrees/app/router/app_route.dart';
import 'package:dgte_degrees/core/auth/session_state.dart';
import 'package:dgte_degrees/core/time/today_provider.dart';
import 'package:dgte_degrees/features/bookings/data/booking.dart';
import 'package:dgte_degrees/features/bookings/data/booking_group.dart';
import 'package:dgte_degrees/features/bookings/presentation/booking_card.dart';
import 'package:dgte_degrees/features/bookings/presentation/booking_help.dart';
import 'package:dgte_degrees/features/bookings/presentation/bookings_controller.dart';
import 'package:dgte_degrees/features/bookings/presentation/customer_scope.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/paging/paged_feed.dart';
import 'package:dgte_degrees/shared/paging/paged_feed_view.dart';
import 'package:dgte_degrees/shared/widgets/brand_bar.dart';
import 'package:dgte_degrees/shared/widgets/content_width.dart';
import 'package:dgte_degrees/shared/widgets/message_view.dart';
import 'package:dgte_degrees/shared/widgets/pill_tabs.dart';
import 'package:dgte_degrees/shared/widgets/screen_heading.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// The Bookings tab: the customer's bookings, newest first. Read again when the customer comes
/// back to the app: the agency may have decided on one meanwhile.
class BookingsScreen extends StatelessWidget {
  const BookingsScreen({super.key});

  @override
  Widget build(BuildContext context) =>
      CustomerScope(builder: (context, session) => _Bookings(session: session));
}

class _Bookings extends ConsumerStatefulWidget {
  const _Bookings({required this.session});

  final SignedIn session;

  @override
  ConsumerState<_Bookings> createState() => _BookingsState();
}

class _BookingsState extends ConsumerState<_Bookings> {
  late final AppLifecycleListener _lifecycle;
  BookingGroup _group = BookingGroup.upcoming;

  BookingsControllerProvider get _provider =>
      bookingsControllerProvider(widget.session);

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(onResume: _reload);
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  void _reload() => ref.invalidate(_provider);

  /// Whether more must load before the group shown has anything in it: a list with nothing to
  /// scroll never asks for more itself.
  bool _needsMore(PagedFeed<Booking>? shown) =>
      shown != null &&
      shown.items.isEmpty &&
      shown.next != null &&
      !shown.loadingMore &&
      shown.moreFailure == null;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final today = ref.watch(todayProvider);
    final feed = ref.watch(_provider);
    final all = feed.value;
    final shown = feed.whenData(
      (all) =>
          all.where((booking) => BookingGroup.of(booking, today) == _group),
    );
    if (_needsMore(shown.value)) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) ref.read(_provider.notifier).loadMore();
      });
    }
    final hasNone = all != null && all.items.isEmpty;

    /// How many there are is known only once all are loaded.
    String labelOf(BookingGroup group, String label) =>
        all == null || all.next != null
        ? label
        : l10n.bookingsCount(
            label,
            all.where((b) => BookingGroup.of(b, today) == group).items.length,
          );

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: PagedFeedView(
          feed: shown,
          listKey: ValueKey(_group),
          onRefresh: () {
            _reload();
            return ref.read(_provider.future);
          },
          onRetry: _reload,
          onLoadMore: () => ref.read(_provider.notifier).loadMore(),
          headers: [
            SliverToBoxAdapter(
              child: ContentWidth(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const BrandBar(),
                    const SizedBox(height: 24),
                    ScreenHeading(
                      l10n.bookingsTitle,
                      intro: l10n.bookingsIntro,
                    ),
                  ],
                ),
              ),
            ),
            if (!hasNone)
              PinnedHeaderSliver(
                child: PillTabs(
                  selected: _group,
                  onSelected: (group) => setState(() => _group = group),
                  tabs: [
                    for (final (group, icon, label) in [
                      (
                        BookingGroup.upcoming,
                        Icons.event_outlined,
                        l10n.bookingsUpcoming,
                      ),
                      (
                        BookingGroup.past,
                        Icons.check_circle_outline,
                        l10n.bookingsPast,
                      ),
                      (
                        BookingGroup.cancelled,
                        Icons.cancel_outlined,
                        l10n.bookingsCancelled,
                      ),
                    ])
                      PillTab(group, icon, labelOf(group, label)),
                  ],
                ),
              ),
          ],
          itemBuilder: (booking) => BookingCard(
            booking: booking,
            onTap: () => context.go(AppRoute.bookingPath(booking.reference)),
          ),
          footer: const ContentWidth(
            padding: EdgeInsets.fromLTRB(16, 4, 16, 24),
            child: BookingHelp(),
          ),
          empty: hasNone
              ? MessageView(
                  icon: Icons.luggage_outlined,
                  title: l10n.bookingsEmptyTitle,
                  message: l10n.bookingsEmpty,
                  actionLabel: l10n.bookingsExplore,
                  onAction: () => context.go(AppRoute.explore.path),
                )
              : MessageView(
                  icon: Icons.luggage_outlined,
                  message: switch (_group) {
                    BookingGroup.upcoming => l10n.bookingsNoneUpcoming,
                    BookingGroup.past => l10n.bookingsNonePast,
                    BookingGroup.cancelled => l10n.bookingsNoneCancelled,
                  },
                ),
        ),
      ),
    );
  }
}
