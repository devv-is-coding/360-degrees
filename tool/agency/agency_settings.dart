import 'package:yaml/yaml.dart';

import 'agency_colors.dart';
import 'agency_problem.dart';
import 'settings_reader.dart';

/// Everything in one agency's `agencies/<id>/agency.yaml`, checked.
class AgencySettings {
  const AgencySettings._({
    required this.id,
    required this.name,
    required this.shortName,
    required this.openedYear,
    required this.apiDomain,
    required this.appId,
    required this.fileName,
    required this.signing,
    required this.publishedVersion,
    required this.downloadPage,
    required this.uptodownPage,
    required this.firebaseAndroidAppId,
    required this.firebaseIosAppId,
    required this.firebaseIosClientId,
    required this.landingAddress,
    required this.pagesProject,
    required this.pageTitle,
    required this.pageDescription,
    required this.shareTitle,
    required this.shareDescription,
    required this.cardCorners,
    required this.fieldCorners,
    required this.sheetCorners,
    required this.landingCardCorners,
    required this.buttonCorners,
    required this.textFont,
    required this.accentFont,
    required this.primary,
    required this.accent,
    required this.iconBackground,
    required this.light,
    required this.dark,
    required this.texts,
  });

  /// Reads [yaml], the settings of the agency in the folder [id].
  ///
  /// Throws an [AgencyProblem] naming everything that is missing, mistyped or unreadable.
  factory AgencySettings.parse(String id, String yaml) {
    final problems = <String>[];
    if (!RegExp(r'^[a-z][a-z0-9-]*$').hasMatch(id)) {
      problems.add(
        'the folder name "$id" must be lowercase letters and digits',
      );
    }
    final Object? values;
    try {
      values = loadYaml(yaml);
    } on YamlException catch (e) {
      throw AgencyProblem(['agency.yaml cannot be read: $e']);
    }
    if (values is! YamlMap) throw AgencyProblem(['agency.yaml is empty']);

    final all = SettingsReader(values, '', problems);
    final app = all.section('app');
    final firebase = all.section('firebase');
    final landing = all.section('landing');
    final corners = all.section('corners');
    final fonts = all.section('fonts');
    final colors = all.section('colors');
    final texts = all.section('texts', optional: true);

    AgencyColors mode(String name) {
      final section = colors.section(name);
      final read = AgencyColors(
        single: {
          for (final key in AgencyColors.singles) key: section.color(key),
        },
        pairs: {
          for (final key in AgencyColors.gradients) key: section.colorPair(key),
        },
      );
      section.refuseOthers();
      return read;
    }

    final settings = AgencySettings._(
      id: id,
      name: all.text('name'),
      shortName: all.text('short_name'),
      openedYear: all.number('opened_year', from: 1900, to: 2100),
      apiDomain: all.text(
        'api_domain',
        pattern: RegExp(r'^[a-z0-9-]+(\.[a-z0-9-]+)+$'),
        shape: 'an address without https:// or a path',
      ),
      appId: app.text(
        'id',
        pattern: RegExp(r'^[a-z][a-z0-9]*(\.[a-z][a-z0-9]*)+$'),
        shape: 'an app id such as world.devvtravels.dumaguete',
      ),
      fileName: app.text(
        'file_name',
        pattern: RegExp(r'^[a-z0-9-]+$'),
        shape: 'lowercase letters, digits and hyphens',
      ),
      signing: app.text(
        'signing',
        pattern: RegExp(r'^key(-[a-z0-9-]+)?\.properties$'),
        shape: 'key.properties or key-<agency>.properties',
      ),
      publishedVersion: app.text(
        'published_version',
        pattern: RegExp(r'^\d+\.\d+\.\d+$'),
        shape: 'a version such as 1.0.0',
      ),
      downloadPage: app.optionalText(
        'download_page',
        pattern: _https,
        shape: 'an address that starts with https://, or empty',
      ),
      uptodownPage: app.optionalText(
        'uptodown_page',
        pattern: RegExp(r'^https://[a-z0-9.-]+\.uptodown\.com/\S*$'),
        shape: 'an address on uptodown.com, or empty',
      ),
      firebaseAndroidAppId: firebase.text(
        'android_app_id',
        pattern: RegExp(r'^1:\d+:android:[0-9a-f]+$'),
        shape: 'a Firebase app id with :android: in it',
      ),
      firebaseIosAppId: firebase.text(
        'ios_app_id',
        pattern: RegExp(r'^1:\d+:ios:[0-9a-f]+$'),
        shape: 'a Firebase app id with :ios: in it',
      ),
      firebaseIosClientId: firebase.text(
        'ios_client_id',
        pattern: RegExp(r'^\d+-[a-z0-9]+\.apps\.googleusercontent\.com$'),
        shape: 'a client id that ends in .apps.googleusercontent.com',
      ),
      landingAddress: landing.text(
        'address',
        pattern: RegExp(r'^https://[a-z0-9.-]+$'),
        shape: 'an address that starts with https:// and has no path',
      ),
      pagesProject: landing.text(
        'pages_project',
        pattern: RegExp(r'^[a-z0-9-]+$'),
        shape: 'the name of a Cloudflare Pages project',
      ),
      pageTitle: landing.text('page_title'),
      pageDescription: landing.text('page_description'),
      shareTitle: landing.text('share_title'),
      shareDescription: landing.text('share_description'),
      cardCorners: corners.number('cards', from: 0, to: 40),
      fieldCorners: corners.number('fields', from: 0, to: 28),
      sheetCorners: corners.number('sheets', from: 0, to: 40),
      landingCardCorners: corners.number('landing_cards', from: 0, to: 40),
      buttonCorners:
          values['corners'] is YamlMap &&
              (values['corners'] as YamlMap)['buttons'] == 'pill'
          ? null
          : corners.number('buttons', from: 0, to: 24),
      textFont: fonts.text('text'),
      accentFont: fonts.text('accent'),
      primary: colors.color('primary'),
      accent: colors.color('accent'),
      iconBackground: colors.color('icon_background'),
      light: mode('light'),
      dark: mode('dark'),
      texts: texts.texts(),
    );
    corners.know('buttons');
    for (final section in [
      all,
      app,
      firebase,
      landing,
      corners,
      fonts,
      colors,
    ]) {
      section.refuseOthers();
    }
    if (problems.isEmpty) {
      problems
        ..addAll(settings.light.unreadable('light'))
        ..addAll(settings.dark.unreadable('dark'));
    }
    if (problems.isNotEmpty) throw AgencyProblem(problems);
    return settings;
  }

  static final RegExp _https = RegExp(r'^https://[^/\s]+\S*$');

  /// The folder's name.
  final String id;
  final String name;
  final String shortName;
  final int openedYear;
  final String apiDomain;
  final String appId;
  final String fileName;
  final String signing;
  final String publishedVersion;
  final String? downloadPage;
  final String? uptodownPage;
  final String firebaseAndroidAppId;
  final String firebaseIosAppId;
  final String firebaseIosClientId;
  final String landingAddress;
  final String pagesProject;
  final String pageTitle;
  final String pageDescription;
  final String shareTitle;
  final String shareDescription;
  final int cardCorners;
  final int fieldCorners;
  final int sheetCorners;
  final int landingCardCorners;

  /// Null for fully round ends.
  final int? buttonCorners;
  final String textFont;
  final String accentFont;
  final String primary;
  final String accent;
  final String iconBackground;
  final AgencyColors light;
  final AgencyColors dark;

  /// The agency's own words, by their name in `lib/l10n/app_en.arb`.
  final Map<String, String> texts;

  /// What no two agencies may share: a folder copied from another one, and not changed enough,
  /// would replace that agency's app or page.
  Map<String, String> get _ownAlone => {
    'api_domain': apiDomain,
    'app.id': appId,
    'app.file_name': fileName,
    'app.signing': signing,
    'firebase.android_app_id': firebaseAndroidAppId,
    'firebase.ios_app_id': firebaseIosAppId,
    'firebase.ios_client_id': firebaseIosClientId,
    'landing.address': landingAddress,
    'landing.pages_project': pagesProject,
  };

  /// Throws an [AgencyProblem] when two of [agencies] share what must be each one's own.
  static void checkUnique(List<AgencySettings> agencies) {
    final problems = <String>[];
    for (final (i, agency) in agencies.indexed) {
      for (final other in agencies.take(i)) {
        for (final MapEntry(:key, :value) in agency._ownAlone.entries) {
          if (other._ownAlone[key] == value) {
            problems.add(
              '${agency.id} and ${other.id} have the same $key: $value',
            );
          }
        }
      }
    }
    if (problems.isNotEmpty) throw AgencyProblem(problems);
  }
}
