import 'package:dgte_degrees/l10n/agency_texts_en.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../support/localized_app.dart';

void main() {
  testWidgets('the app speaks in the agency\'s own words', (tester) async {
    late AppLocalizations l10n;
    await tester.pumpWidget(
      localizedApp(
        Builder(
          builder: (context) {
            l10n = AppLocalizations.of(context);
            return Text(MaterialLocalizations.of(context).okButtonLabel);
          },
        ),
      ),
    );

    expect(l10n, isA<AgencyTextsEn>());
    expect(find.text('OK'), findsOneWidget);
  });
}
