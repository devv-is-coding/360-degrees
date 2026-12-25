import 'package:dgte_degrees/app/theme/agency_look.dart';
import 'package:dgte_degrees/core/app_config/built_in_branding.dart';
import 'package:dgte_degrees/features/landing/presentation/landing_button_styles.dart';
import 'package:dgte_degrees/features/landing/presentation/landing_theme.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets("both kinds of button have the agency's shape", (tester) async {
    late ButtonStyle filled;
    late ButtonStyle outlined;
    await tester.pumpWidget(
      MaterialApp(
        theme: buildLandingTheme(builtInBranding),
        home: Builder(
          builder: (context) {
            filled = landingPillStyle(context);
            outlined = landingOutlineStyle(context);
            return const SizedBox();
          },
        ),
      ),
    );

    expect(filled.shape?.resolve({}), appButtonShape);
    expect(outlined.shape?.resolve({}), appButtonShape);
  });
}
