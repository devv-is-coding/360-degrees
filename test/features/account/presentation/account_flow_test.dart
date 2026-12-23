import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../support/account_replies.dart';
import '../../../support/fake_api.dart';
import '../../../support/fake_firebase_session.dart';
import '../../../support/memory_token_store.dart';
import '../../../support/pump_app.dart';

void main() {
  testWidgets('a guest signs up, sees their account, and signs out', (
    tester,
  ) async {
    final api = FakeApi()
      ..on('GET', 'listings', [listingsPage([])])
      ..on('POST', 'auth/register', [signedInReply(201)])
      ..on('GET', 'me', [
        meReply({'email_verified': false}),
      ])
      ..on('POST', 'auth/logout', [const FakeReply.text(204, '')]);
    final tokens = MemoryTokenStore();
    final firebase = FakeFirebaseSession();
    await pumpApp(
      tester,
      api,
      tokens: tokens,
      firebase: firebase,
      size: const Size(400, 1200),
    );
    await tester.pumpAndSettle();
    Future<void> tap(Finder finder) async {
      await tester.ensureVisible(finder);
      await tester.tap(finder);
      await tester.pumpAndSettle();
    }

    await tap(find.text('Account'));
    await tap(find.widgetWithText(FilledButton, 'Sign in'));
    await tap(find.text('Create an account'));
    for (final (label, text) in [
      ('First name', 'Maria'),
      ('Last name', 'Santos'),
      ('Email', 'maria@example.com'),
      ('Password', 'Str0ng-password'),
    ]) {
      await tester.enterText(find.widgetWithText(TextFormField, label), text);
    }
    await tap(find.widgetWithText(FilledButton, 'Create account'));

    expect(find.text('Maria Santos'), findsOneWidget);
    expect(find.text('Confirm your email'), findsOneWidget);
    expect(firebase.calls, contains(startsWith('signIn maria@example.com')));

    await tap(find.text('Sign out'));

    expect(tokens.token, isNull);
    expect(find.text('Maria Santos'), findsNothing);
    expect(
      api.requestsTo('POST', 'auth/logout').single.headers['Authorization'],
      'Bearer 12|Jm3k',
    );
  });
}
