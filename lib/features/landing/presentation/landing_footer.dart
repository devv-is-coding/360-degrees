import 'package:dgte_degrees/app/theme/app_palette.dart';
import 'package:dgte_degrees/app/theme/app_typography.dart';
import 'package:dgte_degrees/core/agency/current_agency.dart';
import 'package:dgte_degrees/core/app_config/contacts.dart';
import 'package:dgte_degrees/core/links/link_launcher_provider.dart';
import 'package:dgte_degrees/features/landing/presentation/hover_motion.dart';
import 'package:dgte_degrees/features/landing/presentation/hover_underline.dart';
import 'package:dgte_degrees/features/landing/presentation/landing_section.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// The agency's wordmark, its tagline, its contacts (each hidden when not set), the
/// privacy policy and the copyright line.
class LandingFooter extends ConsumerWidget {
  const LandingFooter({
    required this.agencyName,
    required this.foundedYear,
    this.contacts,
    super.key,
  });

  final String agencyName;
  final int foundedYear;

  /// `app-config`'s contacts; null until it loads or when it cannot.
  final Contacts? contacts;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final palette = AppPalette.of(context);
    final text = Theme.of(context).textTheme;
    final launch = ref.watch(linkLauncherProvider);
    final email = contacts?.email;
    final phone = contacts?.phone;
    final quiet = text.bodySmall?.copyWith(color: palette.muted);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: palette.paper,
        border: Border(top: BorderSide(color: palette.line)),
      ),
      child: LandingSection(
        color: Colors.transparent,
        top: 44,
        bottom: 48,
        child: Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 32,
          runSpacing: 24,
          children: [
            _Wordmark(name: agencyName),
            Text(
              l10n.landingFooterTagline('$foundedYear'),
              style: accentStyle(text.titleLarge)
                  ?.copyWith(color: palette.muted, letterSpacing: -0.2),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisSize: MainAxisSize.min,
              children: [
                Wrap(
                  spacing: 8,
                  children: [
                    if (email != null && email.isNotEmpty)
                      _ContactLink(
                        icon: Icons.mail_outline,
                        label: email,
                        semanticsLabel: l10n.landingEmailLabel(email),
                        onPressed: () =>
                            launch(Uri(scheme: 'mailto', path: email)),
                      ),
                    if (phone != null && phone.isNotEmpty)
                      _ContactLink(
                        icon: Icons.call_outlined,
                        label: phone,
                        semanticsLabel: l10n.landingPhoneLabel(phone),
                        onPressed: () => launch(
                          Uri(scheme: 'tel', path: phone.replaceAll(' ', '')),
                        ),
                      ),
                  ],
                ),
                _ContactLink(
                  icon: Icons.shield_outlined,
                  label: l10n.landingPrivacyLink,
                  onPressed: () => launch(
                    Uri.parse('${currentAgency.landingAddress}/privacy'),
                  ),
                ),
                Text(
                  l10n.landingCopyright('${DateTime.now().year}', agencyName),
                  style: quiet,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// An email address, phone number or page: it takes the agency's colour under the mouse, and a thin
/// line draws itself below it.
class _ContactLink extends StatelessWidget {
  const _ContactLink({
    required this.icon,
    required this.label,
    required this.onPressed,
    this.semanticsLabel,
  });

  final IconData icon;
  final String label;
  final String? semanticsLabel;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final ink = AppPalette.of(context).ink;
    final primary = Theme.of(context).colorScheme.primary;
    return HoverMotion(
      builder: (context, value, _) {
        final color = Color.lerp(ink, primary, value)!;
        return TextButton.icon(
          style: TextButton.styleFrom(
            foregroundColor: color,
            overlayColor: Colors.transparent,
            minimumSize: const Size(48, 44),
          ).copyWith(animationDuration: Duration.zero),
          onPressed: onPressed,
          icon: Icon(icon, size: 18),
          label: HoverUnderline(
            drawn: value,
            color: color,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 3),
              child: Text(label, semanticsLabel: semanticsLabel),
            ),
          ),
        );
      },
    );
  }
}

/// The agency's name set as a wordmark: its first word large in the brand colour, the rest in
/// small spaced capitals beside it, as "360 DEGREES / TRAVEL & TOURS".
class _Wordmark extends StatelessWidget {
  const _Wordmark({required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    final text = Theme.of(context).textTheme;
    final words = name.trim().split(RegExp(r'\s+'));
    final rest = words.skip(1).toList();
    final small = text.labelMedium?.copyWith(
      color: palette.ink,
      fontWeight: FontWeight.w600,
      letterSpacing: 2,
      height: 1.2,
    );
    return Semantics(
      label: name,
      excludeSemantics: true,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // A long first word shrinks to fit a narrow screen rather than overflow it.
          Flexible(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: AlignmentDirectional.centerStart,
              child: Text(
                words.first,
                style: text.headlineLarge?.copyWith(
                  color: Theme.of(context).colorScheme.primary,
                  fontWeight: FontWeight.w600,
                  letterSpacing: -1.5,
                ),
              ),
            ),
          ),
          if (rest.isNotEmpty) ...[
            const SizedBox(width: 10),
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(rest.first.toUpperCase(), style: small),
                  if (rest.length > 1)
                    Text(
                      rest.skip(1).join(' ').toUpperCase(),
                      style: small?.copyWith(
                        color: palette.muted,
                        fontWeight: FontWeight.w500,
                        fontSize: (small.fontSize ?? 12) * 0.85,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
