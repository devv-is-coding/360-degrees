import 'package:dgte_degrees/core/auth/firebase_session.dart';
import 'package:dgte_degrees/core/auth/firebase_session_failure.dart';
import 'package:dgte_degrees/core/auth/token_store.dart';
import 'package:dgte_degrees/features/account/data/transfer_store.dart';
import 'package:shared_preferences/shared_preferences.dart';

const String _key = 'agency_domain';

/// Forgets the sign-ins kept on this phone when they were made at another agency address than
/// [agencyDomain]: the session, a transfer being followed and the Firebase session. An account
/// belongs to one agency and opens only at that agency's address (docs/API.md), so after an
/// address change what is kept here is no use.
///
/// The address is noted once the old sign-ins are gone. Until then every launch tries again.
/// A failure never stops the app from starting.
Future<void> forgetOtherAgency({
  required String agencyDomain,
  required SharedPreferencesAsync prefs,
  required TokenStore tokens,
  required TransferStore transfers,
  required FirebaseSession firebase,
}) async {
  try {
    if (await prefs.getString(_key) == agencyDomain) return;
    try {
      await firebase.signOut();
    } on FirebaseSessionFailure {
      // Only the API session opens the customer's data, and the next sign-in replaces this one.
    }
    await transfers.delete();
    await tokens.delete();
    await prefs.setString(_key, agencyDomain);
  } on Exception {
    // Tried again at the next launch. Until then the API refuses the old token by itself.
  }
}
