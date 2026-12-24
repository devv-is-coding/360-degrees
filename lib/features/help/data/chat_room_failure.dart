import 'package:flutter/foundation.dart';

/// Why a chat's messages could not be read or sent, in what the customer can do about it.
enum ChatRoomProblem {
  /// The customer may not: not signed in to Firebase as themselves, or the chat is over.
  refused,

  /// Firestore cannot be reached.
  offline,

  /// Anything else, such as Firebase not set up in this build.
  unavailable,
}

/// Thrown by a [ChatRoom](chat_room.dart). [detail] is for logs only.
@immutable
class ChatRoomFailure implements Exception {
  const ChatRoomFailure(this.problem, [this.detail]);

  final ChatRoomProblem problem;
  final String? detail;

  @override
  String toString() => 'ChatRoomFailure(${problem.name}): $detail';
}
