import 'package:flutter/foundation.dart';

/// How a customer without a token here proves who they are when asking to move. Never logged:
/// [EmailProof] holds a password. One sealed family, so they share this file.
@immutable
sealed class TransferProof {
  const TransferProof();
}

final class EmailProof extends TransferProof {
  const EmailProof({required this.email, required this.password});

  final String email;
  final String password;

  @override
  String toString() => 'EmailProof(<hidden>)';
}

/// The Google account they just signed in to Firebase with.
final class GoogleProof extends TransferProof {
  const GoogleProof();
}
