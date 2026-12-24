import 'package:dgte_degrees/features/help/data/chat_message.dart';
import 'package:dgte_degrees/features/help/data/chat_room.dart';
import 'package:dgte_degrees/features/help/data/chat_room_failure.dart';
import 'package:dgte_degrees/features/help/data/chat_status.dart';

/// The [ChatRoom] of a build without Firestore, such as the web landing page.
class NoChatRoom implements ChatRoom {
  const NoChatRoom();

  static const ChatRoomFailure _unavailable = ChatRoomFailure(
    ChatRoomProblem.unavailable,
    'No Firestore in this build',
  );

  @override
  bool get hasSession => false;

  @override
  Stream<ChatStatus> status(String path) => Stream.error(_unavailable);

  @override
  Stream<List<ChatMessage>> messages(String path) => Stream.error(_unavailable);

  @override
  Future<void> send(String path, String text) async => throw _unavailable;
}
