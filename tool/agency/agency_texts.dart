import 'dart:convert';

import 'agency_problem.dart';
import 'agency_settings.dart';
import 'dart_text.dart';

/// The Dart file that puts [agency]'s own words in the place of the shared ones in [arb]
/// (`lib/l10n/app_en.arb`).
///
/// Throws an [AgencyProblem] for a name that isn't there, and for a text that can't be replaced.
String agencyTextsFile(AgencySettings agency, String arb) {
  final shared = jsonDecode(arb) as Map<String, Object?>;
  final problems = <String>[];
  final members = StringBuffer();
  for (final MapEntry(key: name, value: words) in agency.texts.entries) {
    final original = shared[name];
    if (original is! String || name.startsWith('@')) {
      problems.add('texts.$name is not a text of lib/l10n/app_en.arb');
      continue;
    }
    final details = shared['@$name'] as Map<String, Object?>? ?? const {};
    final placeholders =
        details['placeholders'] as Map<String, Object?>? ?? const {};
    final types = {
      for (final MapEntry(:key, :value) in placeholders.entries)
        key: (value! as Map<String, Object?>)['type'] as String? ?? 'Object',
    };
    // A count or a date is worded by rules of its own, which one plain sentence can't keep.
    if (types.values.any((type) => type != 'String' && type != 'Object')) {
      problems.add('texts.$name counts or formats something: it stays shared');
      continue;
    }
    for (final match in RegExp(r'\{(\w+)\}').allMatches(words)) {
      if (!types.containsKey(match[1])) {
        problems.add('texts.$name has no ${match[0]} to fill in');
      }
    }
    final parameters = [
      for (final MapEntry(:key, :value) in types.entries) '$value $key',
    ].join(', ');
    members
      ..writeln()
      ..writeln('@override')
      ..writeln(
        'String ${types.isEmpty ? 'get $name' : '$name($parameters)'} =>'
        ' ${dartText(words, placeholders: types.keys)};',
      );
  }
  if (problems.isNotEmpty) throw AgencyProblem(problems);
  return '''
// Made by `dart run tool/agency.dart use ${agency.id}`: change agencies/${agency.id}/agency.yaml.

import 'package:dgte_degrees/l10n/app_localizations_en.dart';

/// The app's English texts, with the agency's own words in place of the shared ones.
class AgencyTextsEn extends AppLocalizationsEn {
  AgencyTextsEn([super.locale]);
$members}
''';
}
