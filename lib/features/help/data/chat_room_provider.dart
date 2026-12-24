import 'package:dgte_degrees/features/help/data/chat_room.dart';
import 'package:dgte_degrees/features/help/data/no_chat_room.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'chat_room_provider.g.dart';

/// Where chats live. `lib/main.dart` puts the Firestore one in; it is not named here so that
/// only the app carries Firestore.
@Riverpod(keepAlive: true)
ChatRoom chatRoom(Ref ref) => const NoChatRoom();
