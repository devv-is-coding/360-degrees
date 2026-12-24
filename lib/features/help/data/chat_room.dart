import 'package:dgte_degrees/features/help/data/chat_message.dart';
import 'package:dgte_degrees/features/help/data/chat_room_failure.dart';
import 'package:dgte_degrees/features/help/data/chat_status.dart';

/// The live half of a chat with an agent: the messages, and where it stands, at a chat's
/// `firestore_path` (docs/API.md, *Chat with the agency*).
///
/// Throws, and its streams give, only [ChatRoomFailure].
abstract interface class ChatRoom {
  /// Whether the customer has the Firebase session the messages need.
  bool get hasSession;

  /// The chat's status, each time it changes.
  Stream<ChatStatus> status(String path);

  /// All its messages, oldest first, each time one is added.
  Stream<List<ChatMessage>> messages(String path);

  /// Sends [text]. It shows in [messages] at once, and is done when the server has it.
  Future<void> send(String path, String text);
}
