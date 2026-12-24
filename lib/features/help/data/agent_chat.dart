import 'package:dgte_degrees/core/time/utc_time.dart';
import 'package:dgte_degrees/features/help/data/chat_status.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'agent_chat.freezed.dart';
part 'agent_chat.g.dart';

/// A chat with a member of the agency's staff (docs/API.md, *Chat with the agency*). The
/// messages after [openingMessage] are in Firestore, at [firestorePath].
@freezed
abstract class AgentChat with _$AgentChat {
  const factory AgentChat({
    required String id,
    @JsonKey(unknownEnumValue: ChatStatus.unknown) required ChatStatus status,
    required String firestorePath,
    required String openingMessage,

    /// The first name of who took it; null until then.
    @JsonKey(name: 'accepted_by', fromJson: _firstName)
    required String? agentName,
    @UtcDateTimeConverter() required DateTime createdAt,
  }) = _AgentChat;

  const AgentChat._();

  factory AgentChat.fromJson(Map<String, Object?> json) =>
      _$AgentChatFromJson(json);

  /// Whether it is still going on, or may start.
  bool get isOpen =>
      status == ChatStatus.waiting || status == ChatStatus.active;
}

String? _firstName(Object? agent) => switch (agent) {
  {'first_name': final String name} => name,
  _ => null,
};
