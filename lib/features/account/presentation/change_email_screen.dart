import 'package:dgte_degrees/features/account/presentation/change_email_form.dart';
import 'package:dgte_degrees/features/account/presentation/signed_in_page.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

/// Changing the email the customer signs in with.
class ChangeEmailScreen extends StatelessWidget {
  const ChangeEmailScreen({super.key});

  @override
  Widget build(BuildContext context) => SignedInPage(
    title: AppLocalizations.of(context).accountEmail,
    builder: (account) => ChangeEmailForm(current: account.email),
  );
}
