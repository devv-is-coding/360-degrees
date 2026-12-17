import 'package:dgte_degrees/app/bootstrap/crash_handlers.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';

typedef _Recorded = ({Object error, StackTrace? stack, bool fatal});

void main() {
  late List<_Recorded> recorded;

  setUp(() {
    recorded = [];
    final flutterOnError = FlutterError.onError;
    final platformOnError = PlatformDispatcher.instance.onError;
    addTearDown(() {
      FlutterError.onError = flutterOnError;
      PlatformDispatcher.instance.onError = platformOnError;
    });
    installCrashHandlers(
      (Object error, StackTrace? stack, {required bool fatal}) =>
          recorded.add((error: error, stack: stack, fatal: fatal)),
    );
  });

  test('a framework error is recorded as fatal', () {
    final error = StateError('build failed');
    final stack = StackTrace.current;

    FlutterError.onError!(FlutterErrorDetails(exception: error, stack: stack));

    expect(recorded.single.error, same(error));
    expect(recorded.single.stack, same(stack));
    expect(recorded.single.fatal, isTrue);
  });

  test('an uncaught async error is recorded as fatal and handled', () {
    final error = StateError('lost future');
    final stack = StackTrace.current;

    final handled = PlatformDispatcher.instance.onError!(error, stack);

    expect(handled, isTrue);
    expect(recorded.single.error, same(error));
    expect(recorded.single.fatal, isTrue);
  });
}
