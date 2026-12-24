import 'package:flutter/foundation.dart';

/// One message of a chat with an agent.
@immutable
class ChatMessage {
  const ChatMessage({
    required this.id,
    required this.text,
    required this.isMine,
    required this.sentAt,
  });

  final String id;
  final String text;

  /// Whether the customer wrote it; otherwise the agent did.
  final bool isMine;

  /// When it reached the server; null while it is on its way.
  final DateTime? sentAt;
}
