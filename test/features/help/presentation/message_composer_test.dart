import 'package:dgte_degrees/app/theme/app_theme.dart';
import 'package:dgte_degrees/core/app_config/built_in_branding.dart';
import 'package:dgte_degrees/features/help/presentation/message_composer.dart';
import 'package:dgte_degrees/l10n/agency_localizations.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('the send arrow stands out: ${brightness.name}', (
      tester,
    ) async {
      final theme = buildAppTheme(builtInBranding, brightness);
      final text = TextEditingController(text: 'Hello');
      addTearDown(text.dispose);
      await tester.pumpWidget(
        MaterialApp(
          theme: theme,
          localizationsDelegates: agencyLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: MessageComposer(
              controller: text,
              hint: 'Write',
              maxLength: 10,
              onSend: (_) {},
            ),
          ),
        ),
      );
      final arrow = tester.element(find.byIcon(Icons.arrow_upward));
      expect(IconTheme.of(arrow).color, theme.colorScheme.onPrimary);
    });
  }
}
