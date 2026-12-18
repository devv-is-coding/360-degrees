import 'package:dgte_degrees/core/app_config/branding.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

/// The agency's logo, in a circle unless [round] is off: its `logo_url`, or the bundled logo
/// when it has none or the picture fails to load.
class AgencyLogo extends StatelessWidget {
  const AgencyLogo({
    required this.branding,
    this.size = 48,
    this.round = true,
    super.key,
  });

  /// The bundled logo for small sizes (256 px).
  static const String builtInAsset = 'assets/branding/logo.jpg';

  /// The bundled logo for large sizes (520 px).
  static const String builtInLargeAsset = 'assets/branding/logo_large.jpg';

  final Branding branding;
  final double size;
  final bool round;

  @override
  Widget build(BuildContext context) {
    final pixels = (size * MediaQuery.devicePixelRatioOf(context)).round();
    final builtIn = Image.asset(
      size > 128 ? builtInLargeAsset : builtInAsset,
      width: size,
      height: size,
      fit: BoxFit.cover,
      cacheWidth: pixels,
      excludeFromSemantics: true,
    );
    final logoUrl = branding.logoUrl;
    return Semantics(
      label: AppLocalizations.of(context)
          .landingLogoLabel(branding.displayName),
      image: true,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(round ? size / 2 : 0),
        child: logoUrl == null
            ? builtIn
            : Image.network(
                logoUrl.toString(),
                width: size,
                height: size,
                fit: BoxFit.cover,
                cacheWidth: pixels,
                excludeFromSemantics: true,
                errorBuilder: (context, error, stackTrace) => builtIn,
              ),
      ),
    );
  }
}
