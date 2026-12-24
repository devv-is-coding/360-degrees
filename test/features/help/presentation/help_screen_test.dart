import 'package:dgte_degrees/app/router/app_router.dart';
import 'package:dgte_degrees/core/auth/session_controller.dart';
import 'package:dgte_degrees/features/help/data/assistant_failure.dart';
import 'package:dgte_degrees/features/help/data/chat_status.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../support/chat_replies.dart';
import '../../../support/fake_api.dart';
import '../../../support/fake_assistant.dart';
import '../../../support/fake_chat_room.dart';
import '../../../support/pump_app.dart';
import '../../../support/real_fonts.dart';

void main() {
  late FakeApi api;
  late FakeChatRoom room;
  late FakeAssistantModel model;
  late MemoryAssistantConsentStore consent;
  late ProviderContainer container;

  setUp(() {
    room = FakeChatRoom();
    model = FakeAssistantModel();
    consent = MemoryAssistantConsentStore(given: true);
    api = FakeApi()
      ..on('GET', 'listings', [listingsPage([])])
      ..on('POST', 'auth/logout', [const FakeReply.json(204, null)])
      ..on('GET', 'chat-requests/current', [noChatReply])
      ..on('GET', 'assistant/context', [assistantContextReply()]);
  });

  Future<void> start(
    WidgetTester tester, {
    String? token,
    List<String> features = const [
      'catalog',
      'bookings',
      'chat',
      'notifications',
    ],
    Size size = const Size(400, 900),
    double textScale = 1,
  }) async {
    if (token != null) {
      api.on('GET', 'notifications', [
        const FakeReply.json(200, {
          'data': <Object?>[],
          'links': {'next': null},
          'meta': {'total': 0, 'unread_count': 0},
        }),
      ]);
    }
    container = await pumpApp(
      tester,
      api,
      features: features,
      token: token,
      chatRoom: room,
      assistant: model,
      consent: consent,
      size: size,
      textScale: textScale,
    );
    await tester.pumpAndSettle();
  }

  Future<void> open(WidgetTester tester, {String? token}) async {
    await start(tester, token: token);
    await tester.tap(find.text('Help'));
    await tester.pumpAndSettle();
  }

  String location() =>
      container.read(appRouterProvider).routeInformationProvider.value.uri.path;

  /// Asks, and waits until the model has the question.
  Future<void> ask(WidgetTester tester, String question) async {
    await tester.enterText(find.byType(TextField), question);
    await tester.pump();
    await tester.tap(find.byTooltip('Send'));
    for (var i = 0; i < 5; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  Future<void> answer(WidgetTester tester, List<String> pieces) async {
    pieces.forEach(model.answers.last.add);
    model.answers.last.close().ignore();
    await tester.pumpAndSettle();
  }

  testWidgets('is the third tab, and only with chat in the plan', (
    tester,
  ) async {
    await start(tester);
    expect(
      [
        for (final tab in tester.widgetList<NavigationDestination>(
          find.byType(NavigationDestination),
        ))
          tab.label,
      ],
      ['Explore', 'Bookings', 'Help', 'Alerts', 'Account'],
    );
  });

  testWidgets('is hidden without chat in the plan', (tester) async {
    await start(tester, features: const ['catalog', 'bookings']);
    expect(find.text('Help'), findsNothing);
  });

  group('the way to an agent', () {
    final card = find.text('Talk to an agent');

    testWidgets('asks a guest to sign in first', (tester) async {
      await open(tester);
      await tester.tap(card);
      await tester.pumpAndSettle();
      expect(location(), startsWith('/sign-in'));
    });

    testWidgets('says how the open chat stands, live', (tester) async {
      api.on('GET', 'chat-requests/current', [chatReply(waiting), chatReply()]);
      await open(tester, token: 't1');
      expect(find.text('Waiting for an agent'), findsOneWidget);

      room.setStatus(ChatStatus.active);
      await tester.pumpAndSettle();
      expect(find.text("You're chatting with Ana."), findsOneWidget);

      await tester.tap(card);
      await tester.pumpAndSettle();
      expect(location(), '/help/chat');
    });
  });

  group('the notice', () {
    testWidgets('comes before the first question, and can be declined', (
      tester,
    ) async {
      consent.given = false;
      await open(tester);

      await ask(tester, 'Do you go to Siquijor?');
      expect(find.text('Before you ask'), findsOneWidget);
      expect(find.textContaining('aged 18 or older'), findsOneWidget);
      expect(find.textContaining('people may read it'), findsOneWidget);
      await tester.tap(find.text('Not now'));
      await tester.pumpAndSettle();

      expect(model.asked, isEmpty);
      expect(consent.given, isFalse);
      expect(api.requestsTo('GET', 'assistant/context'), isEmpty);
      expect(find.text('Do you go to Siquijor?'), findsOneWidget);
    });

    testWidgets('comes once', (tester) async {
      consent.given = false;
      await open(tester);

      await tester.tap(find.text('How do I book?'));
      await tester.pumpAndSettle();
      await tester.tap(find.text("I'm 18 or older, continue"));
      for (var i = 0; i < 5; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      expect(model.asked.single.question, 'How do I book?');
      expect(consent.given, isTrue);
      await answer(tester, ['Pick a trip.']);

      await ask(tester, 'And then?');
      expect(find.text('Before you ask'), findsNothing);
      expect(model.asked, hasLength(2));
      await answer(tester, ['Pay.']);
    });

    testWidgets('comes again for the next person, wherever they sign out', (
      tester,
    ) async {
      await start(tester, token: 't1');

      container.read(sessionControllerProvider.notifier).signOut().ignore();
      await tester.pumpAndSettle();

      expect(consent.given, isFalse);
    });
  });

  group('the assistant', () {
    testWidgets('writes its answer from the agency facts alone', (
      tester,
    ) async {
      await open(tester, token: 't1');

      await ask(tester, 'How much is Apo Island?');
      model.answers.last.add('From ');
      await tester.pump();
      expect(find.text('From '), findsOneWidget);
      model.answers.last.add('₱1,299.');
      model.answers.last.close().ignore();
      await tester.pumpAndSettle();

      expect(find.text('From ₱1,299.'), findsOneWidget);
      expect(model.asked.single.instructions, contains('Apo Island Day Trip'));
      expect(model.asked.single.model, 'gemini-3.5-flash-lite');
      expect(model.asked.single.history, isEmpty);
      expect(find.text('How do I book?'), findsNothing);
    });

    testWidgets('remembers the answers before', (tester) async {
      await open(tester);
      await ask(tester, 'One?');
      await answer(tester, ['First.']);
      await ask(tester, 'Two?');

      expect(model.asked.last.history.single.question, 'One?');
      expect(model.asked.last.history.single.answer, 'First.');
      await answer(tester, ['Second.']);
    });

    testWidgets('takes one question at a time', (tester) async {
      await open(tester);
      await ask(tester, 'One?');
      await ask(tester, 'Two?');

      expect(model.asked, hasLength(1));
      expect(find.text('Two?'), findsOneWidget);
      await answer(tester, ['First.']);
    });

    for (final (problem, text, again) in [
      (AssistantProblem.offline, "You're offline", true),
      (AssistantProblem.busy, 'The assistant is busy', true),
      (AssistantProblem.refused, "can't answer that one", false),
      (AssistantProblem.unavailable, "isn't available right now", true),
    ]) {
      testWidgets('says so when it fails: ${problem.name}', (tester) async {
        await open(tester);
        await ask(tester, 'One?');
        model.answers.last.addError(AssistantFailure(problem));
        await tester.pumpAndSettle();

        expect(find.textContaining(text), findsOneWidget);
        expect(find.text('Try again'), again ? findsOneWidget : findsNothing);
        expect(find.text('Talk to an agent'), findsNWidgets(2));
      });
    }

    testWidgets('answers the same question on another try', (tester) async {
      api.on('GET', 'assistant/context', [
        const FakeReply.connectionError(),
        assistantContextReply(),
      ]);
      await open(tester);
      await ask(tester, 'One?');
      expect(find.textContaining("You're offline"), findsOneWidget);

      await tester.tap(find.text('Try again'));
      for (var i = 0; i < 5; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      await answer(tester, ['First.']);

      expect(find.text('One?'), findsOneWidget);
      expect(find.text('First.'), findsOneWidget);
    });

    testWidgets('gives up on an answer that never comes', (tester) async {
      await open(tester);
      await ask(tester, 'One?');

      await tester.pump(const Duration(seconds: 31));
      await tester.pumpAndSettle();

      expect(find.text('Try again'), findsOneWidget);
      // The phone is online: the facts just came.
      expect(find.textContaining('The assistant is busy'), findsOneWidget);
    });

    testWidgets('starts over, even while it writes', (tester) async {
      await open(tester);
      await ask(tester, 'One?');
      await tester.tap(find.text('Start over'));
      model.answers.last.add('Late.');
      await tester.pumpAndSettle();

      expect(find.text('One?'), findsNothing);
      expect(find.text('Late.'), findsNothing);
      expect(find.text('How do I book?'), findsOneWidget);
    });

    testWidgets('forgets everything when the customer signs out', (
      tester,
    ) async {
      await open(tester, token: 't1');
      await ask(tester, 'One?');
      await answer(tester, ['First.']);
      await tester.enterText(find.byType(TextField), 'Not sent yet');
      await tester.tap(find.text('Account'));
      await tester.pumpAndSettle();

      container.read(sessionControllerProvider.notifier).signOut().ignore();
      await tester.pumpAndSettle();

      await tester.tap(find.text('Help'));
      await tester.pumpAndSettle();

      expect(find.text('One?'), findsNothing);
      expect(find.text('First.'), findsNothing);
      expect(find.text('Not sent yet'), findsNothing);
    });
  });

  group('fits a small phone with large text', () {
    setUpAll(loadAppFonts);
    testWidgets('with an answer', (tester) async {
      await start(tester, size: const Size(320, 568), textScale: 2);
      container.read(appRouterProvider).go('/help');
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      await ask(tester, 'How much is the trip to Apo Island in January?');
      await answer(tester, ['It costs ₱1,299.00 for each person.']);
      expect(tester.takeException(), isNull);
    });
  });
}
