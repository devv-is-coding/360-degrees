import 'dart:async';

import 'package:dgte_degrees/core/auth/firebase_session.dart';
import 'package:dgte_degrees/core/auth/firebase_session_failure.dart';
import 'package:dgte_degrees/core/network/api_client.dart';
import 'package:dgte_degrees/core/network/api_failure.dart';

/// Every way into an account (docs/API.md, *Sign up and sign in*). A sign-in that works hands
/// its token to [_onToken], and nothing else of it is kept. [_alongside] then runs the Firebase
/// sign-in that goes with a token.
///
/// Throws an [ApiFailure], or a [FirebaseSessionFailure] from Google's own sheet.
class AuthService {
  AuthService({
    required this._api,
    required this._firebase,
    required this._deviceName,
    required this._onToken,
    required this._alongside,
  });

  /// A sign-in refused with this code can be followed by a request to move here.
  static const String otherAgencyCode = 'account_belongs_to_another_agency';

  final ApiClient _api;
  final FirebaseSession _firebase;
  final Future<String> Function() _deviceName;
  final Future<void> Function(String token) _onToken;
  final Future<void> Function(String token, Future<void> Function() signIn)
  _alongside;

  /// Makes an account and signs in to it. Optional details left empty are not sent.
  Future<void> register({
    required String firstName,
    required String middleName,
    required String lastName,
    required String contactNumber,
    required String email,
    required String password,
  }) async {
    final token = await _enter('auth/register', {
      'first_name': firstName,
      if (middleName.isNotEmpty) 'middle_name': middleName,
      'last_name': lastName,
      if (contactNumber.isNotEmpty) 'contact_number': contactNumber,
      'email': email,
      'password': password,
      // The form shows the password on request instead of asking for it twice.
      'password_confirmation': password,
    });
    _enterFirebase(token, email, password);
  }

  Future<void> signIn({required String email, required String password}) async {
    final token = await _enter('auth/login', {
      'email': email,
      'password': password,
    });
    _enterFirebase(token, email, password);
  }

  /// Signs in with Google; false when the customer closed Google's sheet.
  Future<bool> signInWithGoogle() async {
    final idToken = await _firebase.googleIdToken();
    if (idToken == null) return false;
    try {
      try {
        await _enter('auth/firebase', {'id_token': idToken});
      } on ApiRefusal catch (failure) {
        if (failure.code != 'invalid_firebase_token') rethrow;
        // It may only have expired: once more with a new one.
        final fresh = await _firebase.idToken(fresh: true);
        if (fresh == null) rethrow;
        await _enter('auth/firebase', {'id_token': fresh});
      }
    } on ApiFailure catch (failure) {
      // Kept only where it is needed next: as proof for a request to move here.
      if (failure is! ApiRefusal || failure.code != otherAgencyCode) {
        await leaveFirebase();
      }
      rethrow;
    }
    return true;
  }

  /// Has the reset link sent, and gives the message to show: the same whether or not the email
  /// has an account.
  Future<String> forgotPassword(String email) => _api.post(
    'auth/forgot-password',
    body: {'email': email},
    decode: (data) => (data! as Map<String, Object?>)['message']! as String,
  );

  Future<String> _enter(String path, Map<String, Object?> body) async {
    final token = await _api.post(
      path,
      body: {...body, 'device_name': await _deviceName()},
      decode: (data) => (data! as Map<String, Object?>)['token']! as String,
    );
    await _onToken(token);
    return token;
  }

  /// Signs in to Firebase with the same details, without keeping the customer waiting.
  void _enterFirebase(String token, String email, String password) => unawaited(
    _alongside(token, () => _firebase.signIn(email: email, password: password)),
  );

  /// Signs out of Firebase, when the customer gives up on a Google account that is not here.
  Future<void> leaveFirebase() async {
    try {
      await _firebase.signOut();
    } on FirebaseSessionFailure {
      // Nothing the customer can do about it.
    }
  }
}
