import 'package:dgte_degrees/app/router/app_route.dart';
import 'package:dgte_degrees/features/account/presentation/account_menu_card.dart';
import 'package:dgte_degrees/features/account/presentation/appearance_tile.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/widgets/content_width.dart';
import 'package:dgte_degrees/shared/widgets/screen_heading.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// The account tab for someone not signed in.
class AccountGuest extends StatelessWidget {
  const AccountGuest({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ContentWidth(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ScreenHeading(l10n.accountHeading, intro: l10n.accountGuest),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: () => context.go(
                  AppRoute.withReturn(
                    AppRoute.signIn.path,
                    AppRoute.account.path,
                  ),
                ),
                child: Text(l10n.signInAction),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        const AccountMenuCard([AppearanceTile()]),
      ],
    );
  }
}
