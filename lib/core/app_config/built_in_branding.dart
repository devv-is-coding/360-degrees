import 'package:dgte_degrees/core/agency/current_agency.dart';
import 'package:dgte_degrees/core/app_config/branding.dart';

/// This build's own branding, from the agency's folder. Used until the agency's config has
/// loaded, and on the web landing page when it cannot load. Once loaded, the agency's
/// branding from the console (`GET app-config`) wins, including the platform's maroon and
/// navy when the agency sets no colours or its plan lacks the branded app.
final Branding builtInBranding = Branding(
  displayName: currentAgency.name,
  logoUrl: null,
  primaryColor: currentAgency.primaryColor,
  accentColor: currentAgency.accentColor,
);
