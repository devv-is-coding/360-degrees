import 'package:dgte_degrees/core/auth/firebase_session.dart';
import 'package:dgte_degrees/core/auth/firebase_session_failure.dart';

/// A [FirebaseSession] in memory: records what it was asked, and fails with [failure] when set.
class FakeFirebaseSession implements FirebaseSession {
  /// What was asked, in order, e.g. `signIn maria@example.com`.
  final List<String> calls = [];

  FirebaseSessionFailure? failure;

  /// Keeps [signIn] from finishing until it does.
  Future<void>? holdSignIn;

  /// The ID tokens given out in turn, the last one repeating; null closes the Google sheet.
  List<String?> idTokens = ['google-1'];

  void _record(String call) {
    calls.add(call);
    if (failure case final failure?) throw failure;
  }

  String? _nextToken() =>
      idTokens.length > 1 ? idTokens.removeAt(0) : idTokens.single;

  @override
  Future<void> signIn({required String email, required String password}) async {
    _record('signIn $email $password');
    await holdSignIn;
  }

  @override
  Future<String?> googleIdToken() async {
    _record('google');
    return _nextToken();
  }

  @override
  Future<String?> idToken({bool fresh = false}) async {
    _record('idToken fresh=$fresh');
    return _nextToken();
  }

  @override
  Future<void> changeEmail({
    required String email,
    required String password,
    required String newEmail,
  }) async => _record('changeEmail $email $newEmail');

  @override
  Future<void> signOut() async => _record('signOut');
}
