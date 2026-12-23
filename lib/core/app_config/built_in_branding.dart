import 'dart:ui';

import 'package:dgte_degrees/core/app_config/branding.dart';

/// This build's own branding: 360 Degrees Travel & Tours, with its logo's plum magenta (the
/// "360" and the wordmark) and indigo (the sky band). Used until the agency's config has
/// loaded, and on the web landing page when it cannot load. Once loaded, the agency's
/// branding from the console (`GET app-config`) wins, including the platform's maroon and
/// navy when the agency sets no colours or its plan lacks the branded app.
const Branding builtInBranding = Branding(
  displayName: '360 Degrees Travel & Tours',
  logoUrl: null,
  primaryColor: Color(0xFFA43263),
  accentColor: Color(0xFF453E68),
);
