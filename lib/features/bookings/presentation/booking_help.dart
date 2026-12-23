import 'package:dgte_degrees/core/app_config/app_config_provider.dart';
import 'package:dgte_degrees/core/links/link_launcher_provider.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// The ways to reach the agency about a booking; nothing when it has set neither a phone nor
/// an email.
class BookingHelp extends ConsumerWidget {
  const BookingHelp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final contacts = ref.watch(
      appConfigProvider.select((config) => config.value?.contacts),
    );
    final phone = contacts?.phone;
    final email = contacts?.email;
    if (phone == null && email == null) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    Future<void> open(Uri link) async {
      final opened = await ref.read(linkLauncherProvider)(link);
      if (opened || !context.mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l10n.bookingHelpFailed)));
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(
                  Icons.support_agent_outlined,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    l10n.bookingHelpTitle,
                    style: theme.textTheme.titleMedium,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                if (phone != null)
                  OutlinedButton.icon(
                    onPressed: () => open(
                      Uri(scheme: 'tel', path: phone.replaceAll(' ', '')),
                    ),
                    icon: const Icon(Icons.call_outlined),
                    label: Text(l10n.bookingHelpCall(phone)),
                  ),
                if (email != null)
                  OutlinedButton.icon(
                    onPressed: () => open(Uri(scheme: 'mailto', path: email)),
                    icon: const Icon(Icons.mail_outline),
                    label: Text(l10n.bookingHelpEmail),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
