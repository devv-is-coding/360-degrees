import 'package:dgte_degrees/app/bootstrap/firebase_auth_session.dart';
import 'package:dgte_degrees/core/auth/firebase_session_failure.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Firebase error codes become what the customer can do about them', () {
    const problems = {
      'network-request-failed': FirebaseSessionProblem.offline,
      'wrong-password': FirebaseSessionProblem.wrongPassword,
      // What Firebase answers with email enumeration protection on.
      'invalid-credential': FirebaseSessionProblem.wrongPassword,
      'email-already-in-use': FirebaseSessionProblem.emailInUse,
      'invalid-new-email': FirebaseSessionProblem.invalidEmail,
      'too-many-requests': FirebaseSessionProblem.tooManyRequests,
      'something-new': FirebaseSessionProblem.unavailable,
    };
    for (final MapEntry(key: code, value: problem) in problems.entries) {
      expect(firebaseProblem(code), problem, reason: code);
    }
  });
}
