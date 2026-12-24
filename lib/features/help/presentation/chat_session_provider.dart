import 'dart:async';

import 'package:dgte_degrees/core/auth/session_controller.dart';
import 'package:dgte_degrees/core/auth/session_state.dart';
import 'package:dgte_degrees/features/help/data/chat_room_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'chat_session_provider.g.dart';

/// How long someone waits for Firebase before being told.
const Duration _patience = Duration(seconds: 10);

/// Whether the customer signed in with [session] has the Firebase session the messages need.
/// Waits a while for a Firebase sign-in still on its way: someone who signs in to chat gets
/// here first. One that takes longer is looked at again when it is done.
@riverpod
Future<bool> chatSession(Ref ref, SignedIn session) async {
  final room = ref.watch(chatRoomProvider);
  final settled = ref
      .read(sessionControllerProvider.notifier)
      .firebaseSettled();
  await settled.timeout(
    _patience,
    onTimeout: () => unawaited(
      settled.then((_) {
        if (ref.mounted) ref.invalidateSelf();
      }),
    ),
  );
  return room.hasSession;
}
