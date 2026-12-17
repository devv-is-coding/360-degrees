import 'package:flutter/foundation.dart';

/// Whether a customer is signed in on this device. The two cases are one sealed family, so
/// they share this file.
@immutable
sealed class SessionState {
  const SessionState();
}

final class SignedOut extends SessionState {
  const SignedOut();

  @override
  bool operator ==(Object other) => other is SignedOut;

  @override
  int get hashCode => (SignedOut).hashCode;

  @override
  String toString() => 'SignedOut()';
}

final class SignedIn extends SessionState {
  const SignedIn(this.token);

  /// The Bearer token. Never log it: [toString] leaves it out.
  final String token;

  @override
  bool operator ==(Object other) => other is SignedIn && other.token == token;

  @override
  int get hashCode => token.hashCode;

  @override
  String toString() => 'SignedIn(<token>)';
}
