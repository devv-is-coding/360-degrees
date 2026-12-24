import 'package:dgte_degrees/core/network/api_client.dart';
import 'package:dgte_degrees/features/help/data/agent_chat.dart';

/// Opens and ends the customer's chat with an agent (docs/API.md, *Chat with the agency*).
class ChatRepository {
  ChatRepository(this._api);

  /// The refusal of a customer without a name or number, which staff need first.
  static const String profileIncomplete = 'profile_incomplete';

  /// The refusal of a second chat while one is open.
  static const String alreadyOpen = 'chat_already_open';

  /// The refusal to withdraw a chat an agent took just now.
  static const String alreadyTaken = 'chat_already_taken';

  /// The refusal to withdraw or end a chat that is over.
  static const String notOpen = 'forbidden';

  final ApiClient _api;

  /// The open chat, or null.
  Future<AgentChat?> current() => _api.get(
    'chat-requests/current',
    decode: (data) => data == null ? null : _chat(data),
  );

  /// Asks for an agent, about [message].
  Future<AgentChat> open(String message) =>
      _api.post('chat-requests', body: {'message': message}, decode: _chat);

  /// Withdraws a chat nobody has taken yet.
  Future<AgentChat> withdraw(String id) =>
      _api.deleteAndRead(_path(id), decode: _chat);

  /// Ends an open chat.
  Future<AgentChat> close(String id) =>
      _api.post('${_path(id)}/close', decode: _chat);

  static AgentChat _chat(Object? data) =>
      AgentChat.fromJson(data! as Map<String, Object?>);

  static String _path(String id) => 'chat-requests/${Uri.encodeComponent(id)}';
}
