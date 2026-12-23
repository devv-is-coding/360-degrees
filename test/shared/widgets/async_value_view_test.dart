import 'dart:async';

import 'package:dgte_degrees/app/provider_retry.dart';
import 'package:dgte_degrees/core/network/api_failure.dart';
import 'package:dgte_degrees/shared/widgets/async_value_view.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../support/localized_app.dart';

Widget view(AsyncValue<List<String>> value, {VoidCallback? onRetry}) =>
    localizedApp(
      AsyncValueView<List<String>>(
        value: value,
        onRetry: onRetry,
        isEmpty: (items) => items.isEmpty,
        empty: const Text('Nothing here'),
        data: (items) => Text(items.join(', ')),
      ),
    );

void main() {
  testWidgets('loading shows a labelled progress indicator', (tester) async {
    await tester.pumpWidget(view(const AsyncLoading()));

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.bySemanticsLabel('Loading'), findsOneWidget);
  });

  testWidgets('data shows the content', (tester) async {
    await tester.pumpWidget(view(const AsyncData(['a', 'b'])));

    expect(find.text('a, b'), findsOneWidget);
  });

  testWidgets('empty data shows the empty state', (tester) async {
    await tester.pumpWidget(view(const AsyncData([])));

    expect(find.text('Nothing here'), findsOneWidget);
  });

  testWidgets('trying again shows that it is trying', (tester) async {
    final answers = [
      () => Future<List<String>>.error(const ApiNetworkFailure('refused')),
      () => Completer<List<String>>().future,
    ];
    final provider = FutureProvider((ref) => answers.removeAt(0)());
    await tester.pumpWidget(
      ProviderScope(
        retry: noProviderRetry,
        child: Consumer(
          builder: (context, ref, _) => view(
            ref.watch(provider),
            onRetry: () => ref.invalidate(provider),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Try again'));
    await tester.pump();

    expect(find.text('Try again'), findsNothing);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('a refusal shows the server message and retries', (tester) async {
    var retries = 0;
    await tester.pumpWidget(
      view(
        const AsyncError(
          ApiUnavailable(code: 'unavailable', message: 'Try again shortly.'),
          StackTrace.empty,
        ),
        onRetry: () => retries++,
      ),
    );

    expect(find.text('Try again shortly.'), findsOneWidget);
    await tester.tap(find.text('Try again'));
    expect(retries, 1);
  });

  testWidgets('offline shows the app own text, not the diagnostic', (
    tester,
  ) async {
    await tester.pumpWidget(
      view(
        const AsyncError(
          ApiNetworkFailure('connectionError: refused'),
          StackTrace.empty,
        ),
      ),
    );

    expect(
      find.text("You're offline. Check your connection and try again."),
      findsOneWidget,
    );
    expect(find.textContaining('refused'), findsNothing);
    expect(find.text('Try again'), findsNothing);
  });

  testWidgets('an unexpected error shows a generic message', (tester) async {
    await tester.pumpWidget(
      view(AsyncError(StateError('bug details'), StackTrace.empty)),
    );

    expect(
      find.text('Something went wrong. Please try again.'),
      findsOneWidget,
    );
    expect(find.textContaining('bug details'), findsNothing);
  });

  testWidgets('long server text wraps without overflow on a small screen', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 480);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      view(
        AsyncError(
          ApiRefusal(status: 409, code: 'x', message: 'Long message. ' * 40),
          StackTrace.empty,
        ),
        onRetry: () {},
      ),
    );

    expect(tester.takeException(), isNull);
  });
}
