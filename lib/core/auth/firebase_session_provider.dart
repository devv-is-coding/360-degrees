import 'package:dgte_degrees/core/auth/firebase_session.dart';
import 'package:dgte_degrees/core/auth/no_firebase_session.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'firebase_session_provider.g.dart';

/// The customer's Firebase session. `lib/main.dart` puts the real one in; it is not named here
/// so that the landing page, which shares `lib/core`, never carries Firebase Auth.
@Riverpod(keepAlive: true)
FirebaseSession firebaseSession(Ref ref) => const NoFirebaseSession();
