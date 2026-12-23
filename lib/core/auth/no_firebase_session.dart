import 'package:dgte_degrees/core/auth/firebase_session.dart';
import 'package:dgte_degrees/core/auth/firebase_session_failure.dart';

/// The [FirebaseSession] of a build without Firebase sign-in, such as the web landing page:
/// always signed out.
class NoFirebaseSession implements FirebaseSession {
  const NoFirebaseSession();

  static const FirebaseSessionFailure _unavailable = FirebaseSessionFailure(
    FirebaseSessionProblem.unavailable,
    'No Firebase session in this build',
  );

  @override
  Future<void> signIn({
    required String email,
    required String password,
  }) async => throw _unavailable;

  @override
  Future<String?> googleIdToken() async => throw _unavailable;

  @override
  Future<String?> idToken({bool fresh = false}) async => null;

  @override
  Future<void> changeEmail({
    required String email,
    required String password,
    required String newEmail,
  }) async => throw _unavailable;

  @override
  Future<void> signOut() async {}
}
