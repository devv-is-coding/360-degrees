import 'package:dgte_degrees/features/check_in/presentation/camera_scanner.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../support/localized_app.dart';

const _camera = MethodChannel('dev.steenbakker.mobile_scanner/scanner/method');

void main() {
  late List<String> calls;

  /// A phone whose owner answers the question for the camera with [allow].
  void phone(WidgetTester tester, {required bool allow}) {
    calls = [];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(_camera, (
      call,
    ) async {
      calls.add(call.method);
      return switch (call.method) {
        'state' => 2,
        'request' => allow,
        'start' => throw PlatformException(code: 'MOBILE_SCANNER_CAMERA_ERROR'),
        _ => null,
      };
    });
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        _camera,
        null,
      ),
    );
  }

  testWidgets('without leave to use the camera, says how to give it', (
    tester,
  ) async {
    phone(tester, allow: false);
    await tester.pumpWidget(localizedApp(CameraScanner(onCode: (_) {})));
    await tester.pumpAndSettle();
    expect(find.textContaining("phone's settings"), findsOneWidget);
    expect(calls.where((call) => call == 'request'), hasLength(1));

    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();
    expect(calls.where((call) => call == 'request'), hasLength(2));
  });

  testWidgets('a camera that does not start says so', (tester) async {
    phone(tester, allow: true);
    await tester.pumpWidget(localizedApp(CameraScanner(onCode: (_) {})));
    await tester.pumpAndSettle();
    expect(find.textContaining("camera didn't start"), findsOneWidget);
    expect(find.text('Try again'), findsOneWidget);
  });
}
