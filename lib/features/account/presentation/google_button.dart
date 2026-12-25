import 'package:dgte_degrees/features/account/presentation/google_logo.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

/// "Continue with Google": signs in, or makes the account when there is none yet. Null
/// [onPressed] disables it.
class GoogleButton extends StatelessWidget {
  const GoogleButton({required this.onPressed, super.key});

  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) => OutlinedButton.icon(
    onPressed: onPressed,
    icon: const GoogleLogo(),
    label: Text(AppLocalizations.of(context).signInGoogle),
  );
}
