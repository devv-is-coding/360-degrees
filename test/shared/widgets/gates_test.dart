import 'package:dgte_degrees/core/app_config/app_config.dart';
import 'package:dgte_degrees/core/app_config/app_config_provider.dart';
import 'package:dgte_degrees/core/app_config/feature.dart';
import 'package:dgte_degrees/shared/widgets/feature_gate.dart';
import 'package:dgte_degrees/shared/widgets/read_only_banner.dart';
import 'package:dgte_degrees/shared/widgets/write_action_gate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../support/app_config_fixture.dart';
import '../../support/localized_app.dart';
import '../../support/test_container.dart';

Widget withConfig(Map<String, Object?> changes, Widget child) =>
    UncontrolledProviderScope(
      container: testContainer(
        overrides: [
          appConfigProvider.overrideWithValue(
            AsyncData(AppConfig.fromJson(appConfigDataWith(changes))),
          ),
        ],
      ),
      child: localizedApp(child),
    );

const readOnlyAgency = {
  'agency': {
    'name': 'Dumaguete Branch',
    'status': 'paused',
    'read_only': true,
    'notice': 'The agency is paused. You can still read your bookings.',
  },
};

Widget writeButton() => WriteActionGate(
  onPressed: () {},
  builder: (context, onPressed) =>
      FilledButton(onPressed: onPressed, child: const Text('Book')),
);

void main() {
  testWidgets('feature gate shows its child only with the feature', (
    tester,
  ) async {
    const gate = FeatureGate(feature: Feature.chat, child: Text('Chat'));

    await tester.pumpWidget(
      withConfig({
        'features': ['chat'],
      }, gate),
    );
    expect(find.text('Chat'), findsOneWidget);

    await tester.pumpWidget(
      withConfig({
        'features': ['catalog'],
      }, gate),
    );
    expect(find.text('Chat'), findsNothing);
  });

  testWidgets('read-only notice shows and write actions disable', (
    tester,
  ) async {
    await tester.pumpWidget(
      withConfig(
        readOnlyAgency,
        const Column(children: [ReadOnlyBanner(), _WriteButton()]),
      ),
    );

    expect(
      find.text('The agency is paused. You can still read your bookings.'),
      findsOneWidget,
    );
    final button = tester.widget<FilledButton>(find.byType(FilledButton));
    expect(button.onPressed, isNull);
  });

  testWidgets('an open agency shows no notice and enables write actions', (
    tester,
  ) async {
    await tester.pumpWidget(
      withConfig(
        const {},
        const Column(children: [ReadOnlyBanner(), _WriteButton()]),
      ),
    );

    expect(
      find.descendant(
        of: find.byType(ReadOnlyBanner),
        matching: find.byType(Text),
      ),
      findsNothing,
    );
    final button = tester.widget<FilledButton>(find.byType(FilledButton));
    expect(button.onPressed, isNotNull);
  });
}

class _WriteButton extends StatelessWidget {
  const _WriteButton();

  @override
  Widget build(BuildContext context) => writeButton();
}
