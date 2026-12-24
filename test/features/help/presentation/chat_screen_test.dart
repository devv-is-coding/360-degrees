import 'dart:async';

import 'package:dgte_degrees/app/router/app_router.dart';
import 'package:dgte_degrees/core/auth/session_controller.dart';
import 'package:dgte_degrees/features/help/data/chat_room_failure.dart';
import 'package:dgte_degrees/features/help/data/chat_status.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../support/account_replies.dart';
import '../../../support/chat_replies.dart';
import '../../../support/fake_api.dart';
import '../../../support/fake_chat_room.dart';
import '../../../support/lifecycle.dart';
import '../../../support/pump_app.dart';
import '../../../support/real_fonts.dart';

const _question = 'Can I bring my dog on the Apo Island trip?';
const _id = '9b2f6c1e-4d7a-4b8e-9f3a-2c5d8e1f7a40';

void main() {
  late FakeApi api;
  late FakeChatRoom room;
  late ProviderContainer container;

  setUp(() {
    room = FakeChatRoom();
    api = FakeApi()
      ..on('GET', 'listings', [listingsPage([])])
      ..on('GET', 'me', [meReply()])
      ..on('POST', 'auth/logout', [const FakeReply.json(204, null)])
      ..on('GET', 'chat-requests/current', [noChatReply]);
  });

  void current(List<FakeReply> replies) =>
      api.on('GET', 'chat-requests/current', replies);

  int reads() => api.requestsTo('GET', 'chat-requests/current').length;

  Future<void> open(
    WidgetTester tester, {
    bool readOnly = false,
    Size size = const Size(400, 900),
    double textScale = 1,
    VoidCallback? onStart,
    bool settle = true,
  }) async {
    container = await pumpApp(
      tester,
      api,
      features: ['catalog', 'chat'],
      token: 't1',
      chatRoom: room,
      readOnly: readOnly,
      size: size,
      textScale: textScale,
    );
    await tester.pumpAndSettle();
    onStart?.call();
    container.read(appRouterProvider).go('/help/chat');
    if (settle) {
      await tester.pumpAndSettle();
    } else {
      await tester.pump(const Duration(seconds: 1));
      await tester.pump(const Duration(seconds: 1));
    }
  }

  String location() =>
      container.read(appRouterProvider).routeInformationProvider.value.uri.path;

  final ask = find.widgetWithText(FilledButton, 'Ask for an agent');
  final waitingTitle = find.text('Waiting for an agent');

  Future<void> write(WidgetTester tester, String text) async {
    await tester.enterText(find.byType(TextField), text);
    await tester.pump();
  }

  Future<void> send(WidgetTester tester, String text) async {
    await write(tester, text);
    await tester.tap(find.byTooltip('Send'));
    await tester.pumpAndSettle();
  }

  group('asking for an agent', () {
    testWidgets('sends the message, then waits', (tester) async {
      api.on('POST', 'chat-requests', [chatReply(waiting, 201)]);
      await open(tester);

      await write(tester, '  $_question ');
      await tester.tap(ask);
      await tester.pumpAndSettle();

      expect(api.requestsTo('POST', 'chat-requests').single.data, {
        'message': _question,
      });
      expect(waitingTitle, findsOneWidget);
      expect(find.text(_question), findsOneWidget);
    });

    testWidgets('needs a message', (tester) async {
      await open(tester);

      await write(tester, '   ');
      await tester.tap(ask);
      await tester.pumpAndSettle();

      expect(find.text('Write what you need help with.'), findsOneWidget);
      expect(api.requestsTo('POST', 'chat-requests'), isEmpty);
    });

    testWidgets('leads to the missing details and back, keeping the message', (
      tester,
    ) async {
      api
        ..on('POST', 'chat-requests', [
          refusalReply(422, 'profile_incomplete', 'Add your name and number.'),
        ])
        ..on('PATCH', 'me', [meReply()]);
      await open(tester);

      await write(tester, _question);
      await tester.tap(ask);
      await tester.pumpAndSettle();
      expect(find.text('Add your name and number.'), findsOneWidget);
      await tester.tap(find.text('Add my details'));
      await tester.pumpAndSettle();
      expect(location(), '/help/chat/details');

      await tester.ensureVisible(find.widgetWithText(FilledButton, 'Save'));
      await tester.tap(find.widgetWithText(FilledButton, 'Save'));
      await tester.pumpAndSettle();

      expect(location(), '/help/chat');
      expect(find.text(_question), findsOneWidget);
      expect(find.text('Add your name and number.'), findsNothing);
    });

    testWidgets('opens the chat that was open already', (tester) async {
      current([noChatReply, chatReply()]);
      api.on('POST', 'chat-requests', [
        refusalReply(409, 'chat_already_open', 'You have an open chat.'),
      ]);
      await open(tester);

      await write(tester, 'And my cat?');
      await tester.tap(ask);
      await tester.pumpAndSettle();

      expect(find.text('Chat with Ana'), findsOneWidget);
      // What they wrote is not lost: it waits to be sent there.
      expect(
        tester.widget<TextField>(find.byType(TextField)).controller!.text,
        'And my cat?',
      );
    });

    testWidgets('keeps the new chat when an older read answers late', (
      tester,
    ) async {
      api.on('POST', 'chat-requests', [chatReply(waiting, 201)]);
      await open(tester);
      await write(tester, _question);
      final late = Completer<void>();
      api.hold('GET', 'chat-requests/current', late.future);
      comeBack(tester);
      await tester.pump();

      await tester.tap(ask);
      await tester.pumpAndSettle();
      expect(waitingTitle, findsOneWidget);
      late.complete();
      await tester.pumpAndSettle();

      expect(waitingTitle, findsOneWidget);
    });

    testWidgets('sends nothing while the agency is read-only', (tester) async {
      await open(tester, readOnly: true);

      await write(tester, _question);
      await tester.tap(ask, warnIfMissed: false);
      await tester.pumpAndSettle();

      expect(find.text('The agency is paused.'), findsWidgets);
      expect(api.requestsTo('POST', 'chat-requests'), isEmpty);
    });
  });

  group('waiting', () {
    testWidgets('turns into the conversation once an agent takes it', (
      tester,
    ) async {
      current([chatReply(waiting), chatReply()]);
      await open(tester);
      expect(waitingTitle, findsOneWidget);

      room.setStatus(ChatStatus.active);
      await tester.pumpAndSettle();

      expect(find.text('Chat with Ana'), findsOneWidget);
      expect(find.text('Ana joined the chat.'), findsOneWidget);
    });

    testWidgets('says the agents are busy after ten minutes', (tester) async {
      current([chatReply(waiting)]);
      await open(tester);
      final busy = find.textContaining('Our agents are busy right now.');
      expect(busy, findsNothing);

      await tester.pump(const Duration(minutes: 9));

      expect(busy, findsOneWidget);
    });

    testWidgets('can be cancelled', (tester) async {
      current([chatReply(waiting)]);
      api.on('DELETE', 'chat-requests/$_id', [
        chatReply({...waiting, 'status': 'cancelled'}),
      ]);
      await open(tester);

      await tester.tap(find.text('Cancel request'));
      await tester.pumpAndSettle();

      expect(ask, findsOneWidget);
      expect(find.text('Your request is cancelled.'), findsOneWidget);
    });

    testWidgets('opens the conversation when an agent was faster', (
      tester,
    ) async {
      current([chatReply(waiting), chatReply()]);
      api.on('DELETE', 'chat-requests/$_id', [
        refusalReply(409, 'chat_already_taken', 'An agent took it.'),
      ]);
      await open(tester);

      await tester.tap(find.text('Cancel request'));
      await tester.pumpAndSettle();

      expect(find.text('Chat with Ana'), findsOneWidget);
      expect(find.text('Your request is cancelled.'), findsNothing);
    });

    testWidgets('asks the API now and then while Firestore fails', (
      tester,
    ) async {
      room.failure = const ChatRoomFailure(ChatRoomProblem.refused, 'x');
      current([chatReply(waiting)]);
      await open(tester);
      final before = reads();

      for (var second = 0; second < 60; second++) {
        await tester.pump(const Duration(seconds: 1));
      }
      expect(reads() - before, inInclusiveRange(3, 5));

      room.failure = null;
      current([chatReply()]);
      for (var second = 0; second < 31; second++) {
        await tester.pump(const Duration(seconds: 1));
      }
      expect(find.text('Chat with Ana'), findsOneWidget);
    });

    testWidgets('that was taken and ended meanwhile shows as ended', (
      tester,
    ) async {
      current([chatReply(waiting), noChatReply]);
      await open(tester);

      room.setStatus(ChatStatus.closed);
      await tester.pumpAndSettle();

      expect(find.text('This chat has ended.'), findsOneWidget);
    });

    testWidgets('is read again on coming back to the app', (tester) async {
      current([chatReply(waiting), chatReply()]);
      await open(tester);

      comeBack(tester);
      await tester.pumpAndSettle();

      expect(find.text('Chat with Ana'), findsOneWidget);
    });
  });

  group('the conversation', () {
    setUp(() => current([chatReply()]));

    testWidgets('shows what both sides write', (tester) async {
      await open(tester);

      room.hear('Hello, dogs may not come along.');
      await tester.pumpAndSettle();
      await send(tester, ' Thank you! ');

      expect(room.sent, ['Thank you!']);
      expect(find.text('Hello, dogs may not come along.'), findsOneWidget);
      expect(find.text('Thank you!'), findsOneWidget);
      expect(
        tester.widget<TextField>(find.byType(TextField)).controller!.text,
        '',
      );
      expect(
        tester.getCenter(find.text('Thank you!')).dy,
        greaterThan(tester.getCenter(find.text(_question)).dy),
      );
    });

    testWidgets('gives a refused message back', (tester) async {
      await open(tester);
      room.sendFailure = const ChatRoomFailure(ChatRoomProblem.refused, 'x');

      await send(tester, 'Thank you!');

      expect(
        tester.widget<TextField>(find.byType(TextField)).controller!.text,
        'Thank you!',
      );
      expect(
        find.textContaining("Your message didn't go through"),
        findsOneWidget,
      );
    });

    testWidgets('does not ask again and again while Firestore lags behind', (
      tester,
    ) async {
      await open(tester);
      room.repeatStatus = ChatStatus.waiting;
      final before = reads();

      room.setStatus(ChatStatus.waiting);
      for (var i = 0; i < 20; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }

      expect(reads() - before, lessThan(3));
    });

    testWidgets('says why the messages are missing, and tries again', (
      tester,
    ) async {
      room.failure = const ChatRoomFailure(ChatRoomProblem.unavailable, 'x');
      await open(tester);
      expect(
        find.text("The messages can't be loaded right now."),
        findsOneWidget,
      );

      room.failure = null;
      await tester.tap(find.text('Try again'));
      await tester.pumpAndSettle();

      expect(find.text(_question), findsOneWidget);
    });

    testWidgets('says when new messages stop coming, and listens again', (
      tester,
    ) async {
      await open(tester);
      room.hear('Hello.');
      await tester.pumpAndSettle();

      room.breakMessages(ChatRoomProblem.refused);
      await tester.pumpAndSettle();
      expect(find.text('Hello.'), findsOneWidget);
      expect(
        find.text("New messages can't be loaded right now."),
        findsOneWidget,
      );

      await tester.tap(find.text('Try again'));
      await tester.pumpAndSettle();
      expect(find.text('Hello.'), findsOneWidget);
      expect(find.text('Try again'), findsNothing);
    });

    testWidgets('says a message was refused even after they left', (
      tester,
    ) async {
      await open(tester);
      final refused = Completer<void>();
      room
        ..sendFailure = const ChatRoomFailure(ChatRoomProblem.refused, 'x')
        ..holdSend = refused.future;
      await send(tester, 'Thank you!');
      container.read(appRouterProvider).go('/');
      await tester.pumpAndSettle();

      refused.complete();
      await tester.pumpAndSettle();

      expect(
        find.textContaining("Your message didn't go through"),
        findsOneWidget,
      );
    });

    testWidgets('stays readable once the agent ends it', (tester) async {
      current([chatReply(), noChatReply]);
      await open(tester);
      room.hear('Goodbye.');

      room.setStatus(ChatStatus.closed);
      await tester.pumpAndSettle();

      expect(find.text('Goodbye.'), findsOneWidget);
      expect(find.text('This chat has ended.'), findsOneWidget);
      expect(find.byType(TextField), findsNothing);

      await tester.tap(find.text('Start a new chat'));
      await tester.pumpAndSettle();
      expect(ask, findsOneWidget);
    });

    testWidgets('ends when the customer says so twice', (tester) async {
      api.on('POST', 'chat-requests/$_id/close', [
        chatReply({'status': 'closed'}),
      ]);
      await open(tester);

      await tester.tap(find.text('End chat'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Keep chatting'));
      await tester.pumpAndSettle();
      expect(api.requestsTo('POST', 'chat-requests/$_id/close'), isEmpty);

      await tester.tap(find.text('End chat'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(FilledButton, 'End chat'));
      await tester.pumpAndSettle();

      expect(find.text('This chat has ended.'), findsOneWidget);
    });
  });

  testWidgets('waits for a Firebase sign-in still on its way', (tester) async {
    room.hasSession = false;
    final entering = Completer<void>();
    await open(
      tester,
      onStart: () => container
          .read(sessionControllerProvider.notifier)
          .alongside('t1', () => entering.future)
          .ignore(),
      settle: false,
    );
    expect(find.text('Sign in again'), findsNothing);

    room.hasSession = true;
    entering.complete();
    await tester.pumpAndSettle();

    expect(ask, findsOneWidget);
  });

  testWidgets('does not wait for ever for a Firebase sign-in', (tester) async {
    room.hasSession = false;
    final entering = Completer<void>();
    await open(
      tester,
      onStart: () => container
          .read(sessionControllerProvider.notifier)
          .alongside('t1', () => entering.future)
          .ignore(),
      settle: false,
    );

    await tester.pump(const Duration(seconds: 10));
    await tester.pumpAndSettle();
    expect(find.text('Sign in again'), findsOneWidget);

    // It came through after all.
    room.hasSession = true;
    entering.complete();
    await tester.pumpAndSettle();
    expect(ask, findsOneWidget);
  });

  testWidgets('without a Firebase session asks to sign in again', (
    tester,
  ) async {
    room.hasSession = false;
    current([chatReply()]);
    await open(tester);

    await tester.tap(find.text('Sign in again'));
    await tester.pumpAndSettle();

    expect(location(), startsWith('/sign-in'));
  });

  testWidgets('is gone once the customer signs out', (tester) async {
    current([chatReply()]);
    await open(tester);
    expect(find.text(_question), findsOneWidget);

    container.read(sessionControllerProvider.notifier).signOut().ignore();
    await tester.pumpAndSettle();

    expect(find.text(_question), findsNothing);
    expect(location(), startsWith('/sign-in'));
  });

  testWidgets('of one customer never shows to the next', (tester) async {
    current([chatReply(), noChatReply]);
    await open(tester);
    room.hear('Private.');
    await tester.pumpAndSettle();
    final session = container.read(sessionControllerProvider.notifier)
      ..signOut().ignore();
    await tester.pumpAndSettle();
    session.signedIn('t2').ignore();
    await tester.pumpAndSettle();
    container.read(appRouterProvider).go('/help/chat');
    await tester.pumpAndSettle();

    expect(find.text('Private.'), findsNothing);
    expect(find.text(_question), findsNothing);
    expect(ask, findsOneWidget);
  });

  testWidgets('says why it cannot load, and tries again', (tester) async {
    current([const FakeReply.connectionError(), chatReply()]);
    await open(tester);

    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();

    expect(find.text('Chat with Ana'), findsOneWidget);
  });

  group('fits a small phone with large text', () {
    setUpAll(loadAppFonts);
    for (final (name, replies) in [
      ('the form', [noChatReply]),
      ('waiting', [chatReply(waiting)]),
      ('the conversation', [chatReply()]),
    ]) {
      testWidgets(name, (tester) async {
        current(replies);
        await open(tester, size: const Size(320, 568), textScale: 2);
        expect(tester.takeException(), isNull);
      });
    }
  });
}
