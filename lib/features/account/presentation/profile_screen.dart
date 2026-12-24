import 'package:dgte_degrees/features/account/presentation/profile_form.dart';
import 'package:dgte_degrees/features/account/presentation/signed_in_page.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

/// The customer's name and mobile number.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({this.returnTo, super.key});

  /// The path to go to once saved; the account's when null.
  final String? returnTo;

  @override
  Widget build(BuildContext context) => SignedInPage(
    title: AppLocalizations.of(context).accountDetails,
    builder: (account) => ProfileForm(account: account, returnTo: returnTo),
  );
}
