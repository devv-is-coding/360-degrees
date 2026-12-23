import 'package:dgte_degrees/features/account/presentation/profile_form.dart';
import 'package:dgte_degrees/features/account/presentation/signed_in_page.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

/// The customer's name and mobile number.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) => SignedInPage(
    title: AppLocalizations.of(context).accountDetails,
    builder: (account) => ProfileForm(account: account),
  );
}
