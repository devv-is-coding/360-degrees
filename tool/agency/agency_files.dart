import 'dart:convert';

import 'agency_colors.dart';
import 'agency_problem.dart';
import 'agency_settings.dart';
import 'agency_texts.dart';
import 'dart_text.dart';

/// Every text file that holds something of the agency's, by its path, as it should be for
/// [agency]. [read] gives a file of the project as it is now: some keep the rest of what is in
/// them. [icons] tells what the app's icons were made from ([AgencyIcons.stamp]), and [pictures]
/// which pictures that gave ([AgencyIcons.madeStamp]).
///
/// The Dart files still have to be formatted.
Map<String, String> agencyFiles(
  AgencySettings agency, {
  required String icons,
  required String pictures,
  required String Function(String path) read,
}) => {
  'lib/core/agency/current_agency.dart': _agency(agency),
  'lib/app/theme/agency_look.dart': _look(agency),
  'lib/l10n/agency_texts_en.dart': agencyTextsFile(
    agency,
    read('lib/l10n/app_en.arb'),
  ),
  'pubspec.yaml': read('pubspec.yaml')
      .replaceAll(RegExp('agencies/[a-z0-9-]+/'), 'agencies/${agency.id}/'),
  'android/agency.properties': _android(agency, icons, pictures),
  'android/app/src/main/res/values/colors.xml': _androidColors(
    'light',
    agency.light,
    iconBackground: agency.iconBackground,
  ),
  'android/app/src/main/res/values-night/colors.xml': _androidColors(
    'dark',
    agency.dark,
  ),
  _infoPlist: _iosName(agency, read(_infoPlist)),
  _xcodeProject: read(_xcodeProject).replaceAllMapped(
    RegExp(r'PRODUCT_BUNDLE_IDENTIFIER = [\w.]+?(\.RunnerTests)?;'),
    (match) => 'PRODUCT_BUNDLE_IDENTIFIER = ${agency.appId}${match[1] ?? ''};',
  ),
  'ios/Runner/Assets.xcassets/LaunchBackground.colorset/Contents.json':
      _iosColors(agency),
  'web/index.html': _page(agency, read('tool/agency/web/index.html')),
  'web/privacy.html': _page(agency, read('tool/agency/web/privacy.html')),
  'web/manifest.json': _json({
    'name': agency.name,
    'short_name': agency.shortName,
    'start_url': '.',
    'display': 'standalone',
    'background_color': agency.iconBackground,
    'theme_color': agency.primary,
    'description': agency.pageDescription,
    'orientation': 'portrait-primary',
    'prefer_related_applications': false,
    'icons': [
      for (final maskable in [false, true])
        for (final size in [192, 512])
          {
            'src': 'icons/Icon-${maskable ? 'maskable-' : ''}$size.png',
            'sizes': '${size}x$size',
            'type': 'image/png',
            if (maskable) 'purpose': 'maskable',
          },
    ],
  }),
  'web/app-version.json': _json({
    'version': agency.publishedVersion,
    'url': agency.downloadPage,
  }),
};

const String _infoPlist = 'ios/Runner/Info.plist';
const String _xcodeProject = 'ios/Runner.xcodeproj/project.pbxproj';

String _json(Object? value) =>
    '${const JsonEncoder.withIndent('  ').convert(value)}\n';

String _madeFrom(AgencySettings agency) =>
    'Made by `dart run tool/agency.dart use ${agency.id}`: change '
    'agencies/${agency.id}/agency.yaml.';

String _dartColor(String color) => 'Color(0xFF${color.substring(1)})';

String _agency(AgencySettings agency) =>
    '''
// ${_madeFrom(agency)}

import 'dart:ui';

import 'package:dgte_degrees/core/agency/agency.dart';

/// The agency this build is for.
const Agency currentAgency = Agency(
  id: ${dartText(agency.id)},
  name: ${dartText(agency.name)},
  shortName: ${dartText(agency.shortName)},
  openedYear: ${agency.openedYear},
  apiDomain: ${dartText(agency.apiDomain)},
  appId: ${dartText(agency.appId)},
  downloadPage: ${agency.downloadPage == null ? 'null' : dartText(agency.downloadPage!)},
  uptodownPage: ${agency.uptodownPage == null ? 'null' : dartText(agency.uptodownPage!)},
  landingAddress: ${dartText(agency.landingAddress)},
  firebaseAndroidAppId: ${dartText(agency.firebaseAndroidAppId)},
  firebaseIosAppId: ${dartText(agency.firebaseIosAppId)},
  firebaseIosClientId: ${dartText(agency.firebaseIosClientId)},
  primaryColor: ${_dartColor(agency.primary)},
  accentColor: ${_dartColor(agency.accent)},
);
''';

String _look(AgencySettings agency) {
  String palette(AgencyColors colors) => [
    'AppPalette(',
    for (final MapEntry(:key, :value) in colors.single.entries)
      '$key: ${_dartColor(value)},',
    for (final MapEntry(:key, :value) in colors.pairs.entries)
      '$key: [${value.map(_dartColor).join(', ')}],',
    ')',
  ].join('\n');

  final buttons = agency.buttonCorners;
  return '''
// ${_madeFrom(agency)}

// These are the constants that `AppPalette.light` and the like name.
// ignore_for_file: use_named_constants

import 'package:dgte_degrees/app/theme/app_palette.dart';
import 'package:material_ui/material_ui.dart';

/// The agency's colours in light and dark mode.
const AppPalette agencyLightPalette = ${palette(agency.light)};

const AppPalette agencyDarkPalette = ${palette(agency.dark)};

/// The corner radius of cards and photos.
const double appCardRadius = ${agency.cardCorners};

/// The corner radius of text fields and small surfaces.
const double appFieldRadius = ${agency.fieldCorners};

/// The corner radius of sheets, dialogs and the photo at the top of Explore.
const double appSheetRadius = ${agency.sheetCorners};

/// The corner radius of the landing page's cards.
const double landingCardRadius = ${agency.landingCardCorners};

/// The shape of buttons, chips and the search bar.
const OutlinedBorder appButtonShape = ${buttons == null ? 'StadiumBorder()' : 'RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular($buttons)))'};

/// The names of the fonts in agencies/${agency.id}/fonts, as their licences call them.
const String textFontName = ${dartText(agency.textFont)};
const String accentFontName = ${dartText(agency.accentFont)};
''';
}

String _android(AgencySettings agency, String icons, String pictures) {
  // A backslash starts an escape in a properties file.
  String value(String text) => text.replaceAll(r'\', r'\\');
  return '''
# ${_madeFrom(agency)}
# Read by android/app/build.gradle.kts.
agency=${agency.id}
appId=${agency.appId}
label=${value(agency.shortName)}
signing=${agency.signing}
# What the app's icons and opening pictures were made from, and what they are.
icons=$icons
pictures=$pictures
''';
}

String _androidColors(
  String mode,
  AgencyColors colors, {
  String? iconBackground,
}) =>
    '''
<?xml version="1.0" encoding="utf-8"?>
<!-- Made by tool/agency.dart from the agency's settings (agencies/README.md). -->
<resources>
${iconBackground == null ? '' : '    <color name="ic_launcher_background">$iconBackground</color>\n'}    <!-- The paper of the app's $mode theme (AppPalette), until Flutter draws. -->
    <color name="launch_background">${colors.single['paper']}</color>
</resources>
''';

String _iosName(AgencySettings agency, String plist) => plist.replaceAllMapped(
  RegExp(r'(<key>CFBundle(?:Display)?Name</key>\s*<string>)[^<]*(</string>)'),
  (match) => '${match[1]}${_escape(agency.shortName)}${match[2]}',
);

String _iosColors(AgencySettings agency) {
  Map<String, Object?> color(AgencyColors colors) {
    final paper = colors.single['paper']!;
    return {
      'color-space': 'srgb',
      'components': {
        'alpha': '1.000',
        'blue': '0x${paper.substring(5, 7)}',
        'green': '0x${paper.substring(3, 5)}',
        'red': '0x${paper.substring(1, 3)}',
      },
    };
  }

  return _json({
    'colors': [
      {'color': color(agency.light), 'idiom': 'universal'},
      {
        'appearances': [
          {'appearance': 'luminosity', 'value': 'dark'},
        ],
        'color': color(agency.dark),
        'idiom': 'universal',
      },
    ],
    'info': {'author': 'xcode', 'version': 1},
  });
}

/// The landing page's shell, with each `[[name]]` of [template] filled in.
String _page(AgencySettings agency, String template) {
  final values = {
    'id': agency.id,
    'name': agency.name,
    'short_name': agency.shortName,
    'page_title': agency.pageTitle,
    'page_description': agency.pageDescription,
    'share_title': agency.shareTitle,
    'share_description': agency.shareDescription,
    'primary': agency.primary,
    'on_primary':
        AgencyColors.contrast('#FFFFFF', agency.primary) >=
            AgencyColors.contrast('#000000', agency.primary)
        ? '#FFFFFF'
        : '#000000',
    // The website is always light.
    ...agency.light.single,
  };
  return template.replaceAllMapped(
    RegExp(r'\[\[(\w+)\]\]'),
    (match) => _escape(values[match[1]]!),
  );
}

String _escape(String text) => text
    .replaceAll('&', '&amp;')
    .replaceAll('<', '&lt;')
    .replaceAll('>', '&gt;')
    .replaceAll('"', '&quot;');

/// Throws an [AgencyProblem] unless [googleServices], the shared Firebase project's settings for
/// Android, knows [agency]'s app under the id its folder gives.
void checkFirebase(AgencySettings agency, String googleServices) {
  final clients =
      (jsonDecode(googleServices) as Map<String, Object?>)['client']!
          as List<Object?>;
  for (final client in clients.cast<Map<String, Object?>>()) {
    final info = client['client_info']! as Map<String, Object?>;
    final android = info['android_client_info']! as Map<String, Object?>;
    if (android['package_name'] != agency.appId) continue;
    if (info['mobilesdk_app_id'] == agency.firebaseAndroidAppId) return;
    final known = info['mobilesdk_app_id'];
    throw AgencyProblem([
      'firebase.android_app_id is not the one google-services.json has: $known',
    ]);
  }
  const file = 'android/app/google-services.json';
  throw AgencyProblem([
    '$file has no ${agency.appId}: add the app in Firebase and download it again',
  ]);
}

/// Whether [googleServices], the text of `google-services.json`, lets this agency's app sign in
/// with Google: Firebase adds a client for each signing key (SHA-1) the app is registered with.
bool hasGoogleSignIn(AgencySettings agency, String googleServices) {
  final clients =
      (jsonDecode(googleServices) as Map<String, Object?>)['client']!
          as List<Object?>;
  return clients
      .cast<Map<String, Object?>>()
      .expand((client) => client['oauth_client'] as List<Object?>? ?? const [])
      .cast<Map<String, Object?>>()
      .any(
        (key) => switch (key['android_info']) {
          {'package_name': final Object? package} => package == agency.appId,
          _ => false,
        },
      );
}
