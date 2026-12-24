import 'package:dgte_degrees/app/router/app_route.dart';
import 'package:dgte_degrees/core/app_config/app_config_provider.dart';
import 'package:dgte_degrees/core/app_config/feature.dart';
import 'package:dgte_degrees/core/auth/session_controller.dart';
import 'package:dgte_degrees/features/account/data/account_controller.dart';
import 'package:dgte_degrees/features/account/data/account_provider.dart';
import 'package:dgte_degrees/features/account/presentation/account_header.dart';
import 'package:dgte_degrees/features/account/presentation/account_menu_card.dart';
import 'package:dgte_degrees/features/account/presentation/appearance_tile.dart';
import 'package:dgte_degrees/features/account/presentation/delete_account_dialog.dart';
import 'package:dgte_degrees/features/account/presentation/verify_email_notice.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/widgets/async_value_view.dart';
import 'package:dgte_degrees/shared/widgets/content_width.dart';
import 'package:dgte_degrees/shared/widgets/write_action_gate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// The account tab for a signed-in customer. Signing out is there even when the account could
/// not be read, and a refresh that fails leaves what was already shown.
class AccountMenu extends ConsumerWidget {
  const AccountMenu({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final account = ref.watch(accountProvider);
    final customer = account.value;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (customer == null)
          AsyncValueView(
            value: account,
            onRetry: () => ref.invalidate(accountControllerProvider),
            data: (_) => const SizedBox.shrink(),
          )
        else ...[
          ContentWidth(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AccountHeader(account: customer),
                if (!customer.emailVerified) ...[
                  const SizedBox(height: 24),
                  VerifyEmailNotice(email: customer.email),
                ],
              ],
            ),
          ),
          const SizedBox(height: 24),
          AccountMenuCard([
            for (final (icon, label, route) in [
              // The way to them when they have no tab.
              if (!ref.watch(hasFeatureProvider(Feature.bookings)))
                (
                  Icons.luggage_outlined,
                  l10n.accountBookings,
                  AppRoute.bookings,
                ),
              if (ref.watch(hasFeatureProvider(Feature.reviews)))
                (Icons.favorite_border, l10n.savedTitle, AppRoute.accountSaved),
              (
                Icons.person_outline,
                l10n.accountDetails,
                AppRoute.accountProfile,
              ),
              (Icons.mail_outline, l10n.accountEmail, AppRoute.accountEmail),
              (
                Icons.lock_outline,
                l10n.accountPassword,
                AppRoute.accountPassword,
              ),
              (Icons.devices, l10n.accountDevices, AppRoute.accountDevices),
            ])
              ListTile(
                leading: Icon(icon),
                title: Text(label),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.go(route.path),
              ),
          ]),
        ],
        const SizedBox(height: 16),
        const AccountMenuCard([AppearanceTile()]),
        const SizedBox(height: 16),
        AccountMenuCard([
          ListTile(
            leading: const Icon(Icons.logout),
            title: Text(l10n.accountSignOut),
            onTap: () => ref.read(sessionControllerProvider.notifier).signOut(),
          ),
          if (customer != null)
            WriteActionGate(
              onPressed: () => showDialog<void>(
                context: context,
                builder: (_) => DeleteAccountDialog(email: customer.email),
              ),
              builder: (context, onPressed) => ListTile(
                leading: const Icon(Icons.delete_outline),
                title: Text(l10n.accountDelete),
                iconColor: theme.colorScheme.error,
                textColor: theme.colorScheme.error,
                enabled: onPressed != null,
                onTap: onPressed,
              ),
            ),
        ]),
      ],
    );
  }
}
