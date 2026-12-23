import 'package:flutter/foundation.dart';

/// Why something that needs Firebase itself did not work, in what the customer can do about it.
enum FirebaseSessionProblem {
  /// No connection, or Firebase did not answer.
  offline,

  /// The password given to confirm it is them is wrong.
  wrongPassword,

  /// The new email already has an account.
  emailInUse,

  /// The new email is not an address Firebase takes.
  invalidEmail,

  /// Too many tries: wait before trying again.
  tooManyRequests,

  /// Anything else, such as Firebase not set up in this build.
  unavailable,
}

/// Thrown by a [FirebaseSession](firebase_session.dart). [detail] is for logs only.
@immutable
class FirebaseSessionFailure implements Exception {
  const FirebaseSessionFailure(this.problem, [this.detail]);

  final FirebaseSessionProblem problem;
  final String? detail;

  @override
  String toString() => 'FirebaseSessionFailure(${problem.name}): $detail';
}
