import 'package:dgte_degrees/core/app_config/branding.dart';
import 'package:dgte_degrees/core/app_config/built_in_branding.dart';
import 'package:dgte_degrees/core/app_config/hex_color_converter.dart';
import 'package:json_annotation/json_annotation.dart';

/// Reads `app-config`'s `branding`, replacing every value the app cannot use (a colour that is
/// not `#RRGGBB`, an empty name, a logo address that is not on the web, or no branding at all)
/// with [builtInBranding]'s: a typing mistake in the console must never keep customers out of
/// the app.
class BrandingConverter implements JsonConverter<Branding, Object?> {
  const BrandingConverter();

  static const HexColorConverter _colors = HexColorConverter();

  @override
  Branding fromJson(Object? json) {
    if (json is! Map) return builtInBranding;
    return Branding(
      displayName: switch (json['display_name']) {
        final String name when name.trim().isNotEmpty => name,
        _ => builtInBranding.displayName,
      },
      logoUrl: switch (json['logo_url']) {
        final String url => _webAddress(url),
        _ => null,
      },
      primaryColor: switch (json['primary_color']) {
        final String hex when _colors.canRead(hex) => _colors.fromJson(hex),
        _ => builtInBranding.primaryColor,
      },
      accentColor: switch (json['accent_color']) {
        final String hex when _colors.canRead(hex) => _colors.fromJson(hex),
        _ => builtInBranding.accentColor,
      },
    );
  }

  @override
  Object? toJson(Branding object) => object.toJson();

  static Uri? _webAddress(String text) {
    final uri = Uri.tryParse(text);
    if (uri == null || uri.host.isEmpty) return null;
    return uri.isScheme('https') || uri.isScheme('http') ? uri : null;
  }
}
