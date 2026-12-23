import 'package:dgte_degrees/core/auth/firebase_session_failure.dart';

/// The customer's Firebase session, kept alongside the API's own
/// (docs/adr/0002-api-first-sign-in-firebase-alongside.md). The API token is what every API
/// call uses; this one is only for what needs Firebase: Google sign-in, changing the email,
/// and later the chat.
///
/// Throws only [FirebaseSessionFailure].
abstract interface class FirebaseSession {
  /// Signs in with the same email and password the API accepted.
  Future<void> signIn({required String email, required String password});

  /// Shows Google's own sheet, signs in to Firebase with the account picked, and gives its
  /// Firebase ID token; null when the customer closed the sheet.
  Future<String?> googleIdToken();

  /// The signed-in customer's ID token, renewed first when [fresh]; null when signed out.
  Future<String?> idToken({bool fresh = false});

  /// Confirms it is them with [email] and [password], then has Firebase send a link to
  /// [newEmail]. The email changes once they open it.
  Future<void> changeEmail({
    required String email,
    required String password,
    required String newEmail,
  });

  Future<void> signOut();
}
