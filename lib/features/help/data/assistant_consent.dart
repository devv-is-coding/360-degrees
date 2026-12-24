import 'package:dgte_degrees/core/auth/session_controller.dart';
import 'package:dgte_degrees/core/auth/session_state.dart';
import 'package:dgte_degrees/features/help/data/assistant_consent_store.dart';
import 'package:dgte_degrees/features/help/data/prefs_assistant_consent_store.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'assistant_consent.g.dart';

@Riverpod(keepAlive: true)
AssistantConsentStore assistantConsentStore(Ref ref) =>
    PrefsAssistantConsentStore(SharedPreferencesAsync());

/// Whether the assistant may be asked: only once the notice was read and accepted. The next
/// person to use the phone is asked again.
@Riverpod(keepAlive: true)
class AssistantConsent extends _$AssistantConsent {
  @override
  Future<bool> build() async {
    ref.listen(sessionControllerProvider, (previous, next) {
      final before = previous?.value;
      if (before is SignedIn && next.value != before) _set(given: false);
    });
    try {
      return await ref.watch(assistantConsentStoreProvider).read();
    } on Exception {
      // Asking again is the safe way.
      return false;
    }
  }

  Future<void> give() => _set(given: true);

  Future<void> _set({required bool given}) async {
    state = AsyncData(given);
    try {
      await ref.read(assistantConsentStoreProvider).write(given: given);
    } on Exception {
      // It holds until the app closes; then it is asked again.
    }
  }
}
