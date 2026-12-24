import 'package:dgte_degrees/app/router/app_route.dart';
import 'package:dgte_degrees/core/auth/session_state.dart';
import 'package:dgte_degrees/features/catalog/data/listing_summary.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_card.dart';
import 'package:dgte_degrees/features/wishlist/presentation/save_button.dart';
import 'package:dgte_degrees/features/wishlist/presentation/wishlist_controller.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/paging/paged_feed.dart';
import 'package:dgte_degrees/shared/paging/paged_feed_view.dart';
import 'package:dgte_degrees/shared/widgets/async_value_view.dart';
import 'package:dgte_degrees/shared/widgets/customer_scope.dart';
import 'package:dgte_degrees/shared/widgets/message_view.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// The customer's saved trips, the last saved first.
class SavedTripsScreen extends StatelessWidget {
  const SavedTripsScreen({super.key});

  @override
  Widget build(BuildContext context) => CustomerScope(
    builder: (context, session) => _SavedTrips(session: session),
  );
}

class _SavedTrips extends ConsumerWidget {
  const _SavedTrips({required this.session});

  final SignedIn session;

  /// Takes [listing] off, and offers to put it back.
  Future<void> _remove(
    BuildContext context,
    WidgetRef ref,
    ListingSummary listing,
  ) async {
    final messenger = ScaffoldMessenger.of(context);
    final l10n = AppLocalizations.of(context);
    final saved = ref.read(wishlistControllerProvider(session).notifier);

    void say(String message, {SnackBarAction? action}) => messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message), action: action));

    Future<bool> set({required bool isSaved}) async {
      try {
        await saved.setSaved(listing, saved: isSaved);
        return true;
      } on Exception catch (e) {
        say(AsyncValueView.failureMessage(e, l10n));
        return false;
      }
    }

    if (!await set(isSaved: false) || !context.mounted) return;
    say(
      l10n.savedRemoved,
      action: SnackBarAction(
        label: l10n.undo,
        onPressed: () {
          // Gone with the customer when they signed out meanwhile.
          if (context.mounted) set(isSaved: true);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final provider = wishlistControllerProvider(session);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.savedTitle)),
      body: PagedFeedView(
        feed: ref
            .watch(provider)
            .whenData(
              (saved) => PagedFeed<ListingSummary>(
                idOf: (listing) => listing.slug,
                items: saved,
              ),
            ),
        onRefresh: () {
          ref.invalidate(provider);
          return ref.read(provider.future);
        },
        onRetry: () => ref.invalidate(provider),
        onLoadMore: () {},
        headers: const [SliverPadding(padding: EdgeInsets.only(top: 8))],
        itemBuilder: (listing) => ListingCard(
          listing: listing,
          onTap: () => context.go(AppRoute.savedTripPath(listing.slug)),
          action: SaveButton(
            listing: listing,
            onRemove: () => _remove(context, ref, listing),
          ),
        ),
        empty: MessageView(
          icon: Icons.favorite_border,
          title: l10n.savedEmptyTitle,
          message: l10n.savedEmpty,
          actionLabel: l10n.bookingsExplore,
          onAction: () => context.go(AppRoute.explore.path),
        ),
      ),
    );
  }
}
