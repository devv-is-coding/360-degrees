import 'package:dgte_degrees/app/app.dart';
import 'package:dgte_degrees/app/bootstrap/firebase_assistant_model.dart';
import 'package:dgte_degrees/app/bootstrap/firebase_auth_session.dart';
import 'package:dgte_degrees/app/bootstrap/firebase_setup.dart';
import 'package:dgte_degrees/app/bootstrap/firestore_chat_room.dart';
import 'package:dgte_degrees/app/bootstrap/font_licenses.dart';
import 'package:dgte_degrees/app/bootstrap/forget_other_agency.dart';
import 'package:dgte_degrees/app/bootstrap/missing_settings_app.dart';
import 'package:dgte_degrees/app/bootstrap/model_licenses.dart';
import 'package:dgte_degrees/app/bootstrap/read_environment.dart';
import 'package:dgte_degrees/app/provider_retry.dart';
import 'package:dgte_degrees/core/appearance/prefs_theme_mode_store.dart';
import 'package:dgte_degrees/core/appearance/saved_theme_mode_provider.dart';
import 'package:dgte_degrees/core/appearance/theme_mode_store_provider.dart';
import 'package:dgte_degrees/core/auth/firebase_session_provider.dart';
import 'package:dgte_degrees/core/auth/secure_token_store.dart';
import 'package:dgte_degrees/core/auth/token_store_provider.dart';
import 'package:dgte_degrees/core/config/app_environment.dart';
import 'package:dgte_degrees/core/config/app_environment_provider.dart';
import 'package:dgte_degrees/features/account/data/secure_transfer_store.dart';
import 'package:dgte_degrees/features/account/data/transfer_store_provider.dart';
import 'package:dgte_degrees/features/help/data/assistant_model_provider.dart';
import 'package:dgte_degrees/features/help/data/chat_room_provider.dart';
import 'package:dgte_degrees/features/intro/data/intro_models.dart';
import 'package:dgte_degrees/features/intro/data/intro_preload.dart';
import 'package:dgte_degrees/features/intro/data/intro_preload_provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  registerFontLicenses();
  registerModelLicenses();
  // Read the --dart-defines first. A build made without them, or a release build with http or
  // DEV_CONNECT_HOST, shows a screen that says so instead of the app (README.md, Getting started).
  final read = readEnvironment(AppEnvironment.fromDefines);
  final environment = read.environment;
  if (environment == null) {
    debugPrint('The app cannot start: ${read.problem}');
    runApp(
      ProviderScope(
        child: MissingSettingsApp(detail: kDebugMode ? read.problem : null),
      ),
    );
    return;
  }

  // Loads while the rest gets ready, so the opening animation starts with the first frame.
  final intro = IntroPreload(IntroModels.load(rootBundle));
  final prefs = SharedPreferencesAsync();
  final themeModes = PrefsThemeModeStore(prefs);
  final tokens = SecureTokenStore();
  final transfers = SecureTransferStore();
  final firebaseSession = FirebaseAuthSession();
  final (themeMode, _) = await (themeModes.read(), setUpFirebase()).wait;
  await forgetOtherAgency(
    agencyDomain: environment.agencyDomain,
    prefs: prefs,
    tokens: tokens,
    transfers: transfers,
    firebase: firebaseSession,
  );
  runApp(
    ProviderScope(
      retry: noProviderRetry,
      overrides: [
        appEnvironmentProvider.overrideWithValue(environment),
        themeModeStoreProvider.overrideWithValue(themeModes),
        savedThemeModeProvider.overrideWithValue(themeMode),
        tokenStoreProvider.overrideWithValue(tokens),
        transferStoreProvider.overrideWithValue(transfers),
        firebaseSessionProvider.overrideWithValue(firebaseSession),
        introPreloadProvider.overrideWithValue(intro),
        chatRoomProvider.overrideWithValue(
          FirestoreChatRoom(
            firestore: chatFirestore,
            uid: () => FirebaseAuth.instance.currentUser?.uid,
          ),
        ),
        assistantModelProvider.overrideWithValue(FirebaseAssistantModel()),
      ],
      child: const App(),
    ),
  );
}
