import 'package:dgte_degrees/core/auth/firebase_session.dart';
import 'package:dgte_degrees/core/auth/firebase_session_failure.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:google_sign_in_platform_interface/google_sign_in_platform_interface.dart';

/// The [FirebaseSession] of the app, on the Firebase SDK. Only `lib/main.dart` names it, so the
/// landing page never carries Firebase Auth.
///
/// Google's sheet comes from google_sign_in's Android and iOS packages through their shared
/// interface, not from the `google_sign_in` package itself: that one also brings a web half,
/// which loads a script from Google on every visit to the landing page.
class FirebaseAuthSession implements FirebaseSession {
  Future<void>? _googleReady;

  @override
  Future<void> signIn({required String email, required String password}) =>
      _guard(
        () => FirebaseAuth.instance.signInWithEmailAndPassword(
          email: email,
          password: password,
        ),
      );

  @override
  Future<String?> googleIdToken() => _guard(() async {
    final google = GoogleSignInPlatform.instance;
    final AuthenticationResults picked;
    try {
      await (_googleReady ??= google.init(const InitParameters()));
      picked = await google.authenticate(const AuthenticateParameters());
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled) return null;
      _googleReady = null;
      rethrow;
    }
    final signedIn = await FirebaseAuth.instance.signInWithCredential(
      GoogleAuthProvider.credential(
        idToken: picked.authenticationTokens.idToken,
      ),
    );
    return signedIn.user?.getIdToken();
  });

  @override
  Future<String?> idToken({bool fresh = false}) =>
      _guard(() async => FirebaseAuth.instance.currentUser?.getIdToken(fresh));

  @override
  Future<void> changeEmail({
    required String email,
    required String password,
    required String newEmail,
  }) => _guard(() async {
    // Signing in again proves it is them, and mends a Firebase session that never started.
    final signedIn = await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    await signedIn.user!.verifyBeforeUpdateEmail(newEmail);
  });

  @override
  Future<void> signOut() => _guard(() async {
    await FirebaseAuth.instance.signOut();
    // So the next Google sign-in asks which account again.
    if (_googleReady != null) {
      await GoogleSignInPlatform.instance.signOut(const SignOutParams());
    }
  });

  static Future<T> _guard<T>(Future<T> Function() action) async {
    try {
      return await action();
    } on FirebaseException catch (e) {
      throw FirebaseSessionFailure(firebaseProblem(e.code), e.code);
    } on GoogleSignInException catch (e) {
      throw FirebaseSessionFailure(
        FirebaseSessionProblem.unavailable,
        'Google: ${e.code.name}',
      );
    } on PlatformException catch (e) {
      throw FirebaseSessionFailure(FirebaseSessionProblem.unavailable, e.code);
    }
  }
}

/// What a Firebase Auth error [code] means to the customer.
@visibleForTesting
FirebaseSessionProblem firebaseProblem(String code) => switch (code) {
  'network-request-failed' => FirebaseSessionProblem.offline,
  'wrong-password' ||
  'invalid-credential' ||
  'user-mismatch' => FirebaseSessionProblem.wrongPassword,
  'email-already-in-use' => FirebaseSessionProblem.emailInUse,
  'invalid-email' ||
  'invalid-new-email' ||
  'missing-new-email' => FirebaseSessionProblem.invalidEmail,
  'too-many-requests' => FirebaseSessionProblem.tooManyRequests,
  _ => FirebaseSessionProblem.unavailable,
};
