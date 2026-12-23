import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/widgets/message_view.dart';
import 'package:material_ui/material_ui.dart';

/// A screen not built yet (its phase comes later): its title and "Coming soon".
class PlaceholderScreen extends StatelessWidget {
  const PlaceholderScreen({required this.title, super.key});

  final String Function(AppLocalizations l10n) title;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(title(l10n))),
      body: MessageView(icon: Icons.schedule, message: l10n.comingSoon),
    );
  }
}
