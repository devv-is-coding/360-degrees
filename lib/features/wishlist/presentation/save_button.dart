import 'package:dgte_degrees/app/router/app_route.dart';
import 'package:dgte_degrees/core/app_config/app_config_provider.dart';
import 'package:dgte_degrees/core/app_config/feature.dart';
import 'package:dgte_degrees/core/auth/session_controller.dart';
import 'package:dgte_degrees/core/auth/session_state.dart';
import 'package:dgte_degrees/features/catalog/data/listing_summary.dart';
import 'package:dgte_degrees/features/wishlist/presentation/save_after_sign_in.dart';
import 'package:dgte_degrees/features/wishlist/presentation/wishlist_controller.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/widgets/async_value_view.dart';
import 'package:dgte_degrees/shared/widgets/write_action_gate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// The heart of a [listing]: saves it, or takes it off. A guest is asked to sign in first.
/// Nothing without `reviews` in the plan, unless it stands in the list of saved trips, which
/// can be emptied on any plan (docs/API.md, *Wishlist*).
class SaveButton extends ConsumerWidget {
  const SaveButton({required this.listing, this.onRemove, super.key});

  final ListingSummary listing;

  /// Takes it off instead, in the list of saved trips.
  final VoidCallback? onRemove;

  Future<void> _set(
    BuildContext context,
    WidgetRef ref,
    SignedIn session, {
    required bool saved,
  }) async {
    final messenger = ScaffoldMessenger.of(context);
    final l10n = AppLocalizations.of(context);
    try {
      await ref
          .read(wishlistControllerProvider(session).notifier)
          .setSaved(listing, saved: saved);
    } on Exception catch (e) {
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(content: Text(AsyncValueView.failureMessage(e, l10n))),
        );
    }
  }

  void _signIn(BuildContext context, WidgetRef ref) {
    ref.read(saveAfterSignInProvider.notifier).remember(listing);
    context.go(
      AppRoute.withReturn(
        AppRoute.signIn.path,
        GoRouterState.of(context).uri.path,
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final onRemove = this.onRemove;
    if (onRemove == null && !ref.watch(hasFeatureProvider(Feature.reviews))) {
      return const SizedBox.shrink();
    }
    final session = ref.watch(sessionControllerProvider).value;
    final isSaved =
        session is SignedIn &&
        ref.watch(
          wishlistControllerProvider(session).select(
            (saved) =>
                saved.value?.any((other) => other.slug == listing.slug) ??
                false,
          ),
        );
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    return WriteActionGate(
      onPressed: () => switch (session) {
        SignedIn() when onRemove != null => onRemove(),
        SignedIn() => _set(context, ref, session, saved: !isSaved),
        SignedOut() || null => _signIn(context, ref),
      },
      builder: (context, onPressed) => IconButton(
        onPressed: onPressed,
        tooltip: isSaved
            ? l10n.unsaveTrip(listing.name)
            : l10n.saveTrip(listing.name),
        style: IconButton.styleFrom(
          backgroundColor: scheme.surfaceContainerLow,
          disabledBackgroundColor: scheme.surfaceContainerLow,
          foregroundColor: isSaved ? scheme.primary : scheme.onSurface,
        ),
        icon: Icon(isSaved ? Icons.favorite : Icons.favorite_border),
      ),
    );
  }
}
