import 'package:dgte_degrees/core/auth/session_state.dart';
import 'package:dgte_degrees/features/help/data/chat_message.dart';
import 'package:dgte_degrees/features/help/data/chat_room_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'chat_messages_provider.g.dart';

/// The messages at [path], oldest first, for the customer signed in with [session].
@riverpod
Stream<List<ChatMessage>> chatMessages(
  Ref ref,
  SignedIn session,
  String path,
) => ref.watch(chatRoomProvider).messages(path);
