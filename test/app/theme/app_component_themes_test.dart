import 'package:dgte_degrees/app/theme/app_theme.dart';
import 'package:dgte_degrees/app/theme/readable_color.dart';
import 'package:dgte_degrees/core/app_config/built_in_branding.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('every control is at least 48 px high, ${brightness.name}', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: buildAppTheme(builtInBranding, brightness),
          home: Scaffold(
            body: Column(
              children: [
                FilledButton(onPressed: () {}, child: const Text('Filled')),
                OutlinedButton(onPressed: () {}, child: const Text('Outlined')),
                TextButton(onPressed: () {}, child: const Text('Text')),
                ChoiceChip(
                  label: const Text('Chip'),
                  selected: true,
                  onSelected: (_) {},
                ),
                const TextField(decoration: InputDecoration(labelText: 'Name')),
              ],
            ),
          ),
        ),
      );

      for (final type in [
        FilledButton,
        OutlinedButton,
        TextButton,
        ChoiceChip,
        TextField,
      ]) {
        expect(
          tester.getSize(find.byType(type)).height,
          greaterThanOrEqualTo(48),
          reason: '$type',
        );
      }
    });

    testWidgets('a picked chip stands out and reads, ${brightness.name}', (
      tester,
    ) async {
      final theme = buildAppTheme(builtInBranding, brightness);
      await tester.pumpWidget(
        MaterialApp(
          theme: theme,
          home: Scaffold(
            body: ChoiceChip(
              label: const Text('Tours'),
              selected: true,
              onSelected: (_) {},
            ),
          ),
        ),
      );

      final color = DefaultTextStyle.of(tester.element(find.text('Tours')))
          .style
          .color!;
      expect(
        contrastRatio(color, theme.colorScheme.primary),
        greaterThanOrEqualTo(4.5),
      );
      expect(
        theme.chipTheme.color!.resolve({WidgetState.selected}),
        theme.colorScheme.primary,
      );
    });
  }

  testWidgets('running text is not spaced out', (tester) async {
    late TextTheme text;
    await tester.pumpWidget(
      MaterialApp(
        theme: buildAppTheme(builtInBranding, Brightness.light),
        home: Builder(
          builder: (context) {
            text = Theme.of(context).textTheme;
            return const SizedBox();
          },
        ),
      ),
    );

    for (final style in [
      text.bodyLarge,
      text.bodyMedium,
      text.bodySmall,
      text.titleMedium,
      text.titleSmall,
      text.labelLarge,
      text.labelMedium,
      text.labelSmall,
    ]) {
      expect(style?.letterSpacing, 0, reason: style?.debugLabel);
    }
  });

  test('picked nights stand out from the page they are on', () {
    for (final brightness in Brightness.values) {
      final theme = buildAppTheme(builtInBranding, brightness);
      final picker = theme.datePickerTheme;
      final band = picker.rangeSelectionBackgroundColor!;

      expect(
        contrastRatio(band, picker.rangePickerBackgroundColor!),
        greaterThan(1.3),
        reason: '$brightness',
      );
      expect(
        contrastRatio(theme.colorScheme.onSurface, band),
        greaterThanOrEqualTo(4.5),
      );
      expect(
        contrastRatio(theme.colorScheme.primary, picker.backgroundColor!),
        greaterThanOrEqualTo(4.5),
      );
    }
  });

  test('the phone navigation bar matches the app, with icons that show', () {
    for (final brightness in Brightness.values) {
      final style = buildAppTheme(
        builtInBranding,
        brightness,
      ).appBarTheme.systemOverlayStyle!;

      expect(style.statusBarBrightness, brightness);
      expect(style.statusBarIconBrightness, isNot(brightness));
      expect(style.systemNavigationBarIconBrightness, isNot(brightness));
      expect(
        ThemeData.estimateBrightnessForColor(style.systemNavigationBarColor!),
        brightness,
      );
    }
  });
}
