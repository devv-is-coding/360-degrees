import 'package:dgte_degrees/app/theme/agency_look.dart';
import 'package:dgte_degrees/app/theme/app_palette.dart';
import 'package:dgte_degrees/app/theme/app_typography.dart';
import 'package:dgte_degrees/core/links/link_launcher_provider.dart';
import 'package:dgte_degrees/features/landing/data/landing_contacts.dart';
import 'package:dgte_degrees/features/landing/presentation/landing_button_styles.dart';
import 'package:dgte_degrees/features/landing/presentation/landing_section.dart';
import 'package:dgte_degrees/features/landing/presentation/scroll_reveal.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// "Book with us now": while the app is not out, the ways to book with the agency today
/// (Messenger, phone, email, the office and its hours). The page leaves it out when [contacts]
/// is empty.
class BookWithUsSection extends ConsumerWidget {
  const BookWithUsSection({
    required this.agencyName,
    required this.contacts,
    super.key,
  });

  final String agencyName;
  final LandingContacts contacts;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final launch = ref.watch(linkLauncherProvider);
    final messenger = contacts.messenger;
    final phone = contacts.phone;
    final email = contacts.email;
    final address = contacts.address;
    final hours = contacts.hours;
    final palette = AppPalette.of(context);
    final onPanel = palette.ink;
    return LandingSection(
      color: palette.paper,
      child: ScrollReveal(
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(landingCardRadius),
            border: Border.all(color: palette.line),
          ),
          child: Padding(
            padding: const EdgeInsets.all(40),
            child: Wrap(
              spacing: 48,
              runSpacing: 28,
              alignment: WrapAlignment.spaceBetween,
              children: [
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 560),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.landingBookTitle,
                        style: accentStyle(text.displaySmall)
                            ?.copyWith(color: onPanel),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        l10n.landingBookBody(agencyName),
                        style: text.bodyLarge?.copyWith(
                          color: palette.muted,
                          height: 1.55,
                        ),
                      ),
                      const SizedBox(height: 24),
                      Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        children: [
                          if (messenger != null)
                            FilledButton.icon(
                              onPressed: () => launch(messenger),
                              icon: const Icon(Icons.chat_bubble_outline),
                              label: Text(l10n.landingBookMessenger),
                              style: landingPillStyle(context),
                            ),
                          if (phone != null)
                            OutlinedButton.icon(
                              onPressed: () => launch(
                                Uri(
                                  scheme: 'tel',
                                  path: phone.replaceAll(' ', ''),
                                ),
                              ),
                              icon: const Icon(Icons.call_outlined),
                              label: Text(l10n.landingPhoneLabel(phone)),
                              style: landingOutlineStyle(context),
                            ),
                          if (email != null)
                            OutlinedButton.icon(
                              onPressed: () =>
                                  launch(Uri(scheme: 'mailto', path: email)),
                              icon: const Icon(Icons.mail_outline),
                              label: Text(l10n.landingEmailLabel(email)),
                              style: landingOutlineStyle(context),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
                if (address != null || hours != null)
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 360),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (address != null)
                          _Detail(
                            icon: Icons.place_outlined,
                            label: l10n.landingBookAddressLabel,
                            value: address,
                          ),
                        if (address != null && hours != null)
                          const SizedBox(height: 20),
                        if (hours != null)
                          _Detail(
                            icon: Icons.schedule_outlined,
                            label: l10n.landingBookHoursLabel,
                            value: hours,
                          ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// One labelled fact, such as the office address.
class _Detail extends StatelessWidget {
  const _Detail({required this.icon, required this.label, required this.value});

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    final text = Theme.of(context).textTheme;
    final onPanel = palette.ink;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: palette.gold),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: text.labelLarge?.copyWith(color: palette.gold),
              ),
              const SizedBox(height: 2),
              Text(value, style: text.bodyLarge?.copyWith(color: onPanel)),
            ],
          ),
        ),
      ],
    );
  }
}
