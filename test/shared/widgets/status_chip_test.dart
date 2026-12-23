import 'package:dgte_degrees/app/theme/app_theme.dart';
import 'package:dgte_degrees/app/theme/readable_color.dart';
import 'package:dgte_degrees/core/app_config/built_in_branding.dart';
import 'package:dgte_degrees/shared/widgets/status_chip.dart';
import 'package:dgte_degrees/shared/widgets/status_tone.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('every tone reads in both modes', (tester) async {
    for (final brightness in Brightness.values) {
      for (final tone in StatusTone.values) {
        await tester.pumpWidget(
          MaterialApp(
            theme: buildAppTheme(builtInBranding, brightness),
            home: Center(child: StatusChip('Pending', tone: tone)),
          ),
        );
        await tester.pumpAndSettle();

        final text = tester.widget<Text>(find.text('Pending'));
        final box =
            tester
                    .widget<DecoratedBox>(
                      find.descendant(
                        of: find.byType(StatusChip),
                        matching: find.byType(DecoratedBox),
                      ),
                    )
                    .decoration
                as BoxDecoration;
        expect(
          contrastRatio(text.style!.color!, box.color!),
          greaterThanOrEqualTo(4.5),
          reason: '$brightness $tone',
        );
      }
    }
  });
}
