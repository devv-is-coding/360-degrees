import 'package:dgte_degrees/app/bootstrap/forget_other_agency.dart';
import 'package:dgte_degrees/core/auth/firebase_session_failure.dart';
import 'package:dgte_degrees/features/account/data/transfer_store.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

import '../../support/fake_firebase_session.dart';
import '../../support/memory_token_store.dart';
import '../../support/memory_transfer_store.dart';

void main() {
  late MemoryTokenStore tokens;
  late MemoryTransferStore transfers;
  late FakeFirebaseSession firebase;

  void signIn() {
    tokens.token = '1|token';
    transfers.key = const TransferKey(id: 7, token: 'transfer');
    firebase.calls.clear();
  }

  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
    tokens = MemoryTokenStore();
    transfers = MemoryTransferStore();
    firebase = FakeFirebaseSession();
  });

  Future<void> launch(String agencyDomain) => forgetOtherAgency(
    agencyDomain: agencyDomain,
    prefs: SharedPreferencesAsync(),
    tokens: tokens,
    transfers: transfers,
    firebase: firebase,
  );

  test('the same agency address keeps the customer signed in', () async {
    await launch('a.example');
    signIn();

    await launch('a.example');

    expect(tokens.token, '1|token');
    expect(transfers.key, isNotNull);
    expect(firebase.calls, isEmpty);
  });

  test('another agency address forgets every sign-in, once', () async {
    await launch('old.example');
    signIn();

    await launch('new.example');

    expect(tokens.token, isNull);
    expect(transfers.key, isNull);
    expect(firebase.calls, ['signOut']);

    signIn();
    await launch('new.example');
    expect(tokens.token, '1|token');
  });

  test('a sign-in from before addresses were noted is forgotten', () async {
    signIn();

    await launch('new.example');

    expect(tokens.token, isNull);
    expect(transfers.key, isNull);
    expect(firebase.calls, ['signOut']);
  });

  test('a token that cannot be deleted is tried again next launch', () async {
    signIn();
    tokens.failDeletes = true;
    await launch('new.example');
    expect(tokens.token, '1|token');
    expect(transfers.key, isNull);

    tokens.failDeletes = false;
    await launch('new.example');
    expect(tokens.token, isNull);
  });

  test('Firebase out of reach does not stop the rest', () async {
    signIn();
    firebase.failure = const FirebaseSessionFailure(
      FirebaseSessionProblem.unavailable,
      'no app',
    );

    await launch('new.example');

    expect(tokens.token, isNull);
    signIn();
    await launch('new.example');
    expect(tokens.token, '1|token');
  });
}
