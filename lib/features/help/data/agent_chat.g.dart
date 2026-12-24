// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'agent_chat.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AgentChat _$AgentChatFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_AgentChat',
  json,
  ($checkedConvert) {
    final val = _AgentChat(
      id: $checkedConvert('id', (v) => v as String),
      status: $checkedConvert(
        'status',
        (v) => $enumDecode(
          _$ChatStatusEnumMap,
          v,
          unknownValue: ChatStatus.unknown,
        ),
      ),
      firestorePath: $checkedConvert('firestore_path', (v) => v as String),
      openingMessage: $checkedConvert('opening_message', (v) => v as String),
      agentName: $checkedConvert('accepted_by', (v) => _firstName(v)),
      createdAt: $checkedConvert(
        'created_at',
        (v) => const UtcDateTimeConverter().fromJson(v as String),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'firestorePath': 'firestore_path',
    'openingMessage': 'opening_message',
    'agentName': 'accepted_by',
    'createdAt': 'created_at',
  },
);

Map<String, dynamic> _$AgentChatToJson(_AgentChat instance) =>
    <String, dynamic>{
      'id': instance.id,
      'status': _$ChatStatusEnumMap[instance.status]!,
      'firestore_path': instance.firestorePath,
      'opening_message': instance.openingMessage,
      'accepted_by': instance.agentName,
      'created_at': const UtcDateTimeConverter().toJson(instance.createdAt),
    };

const _$ChatStatusEnumMap = {
  ChatStatus.waiting: 'waiting',
  ChatStatus.active: 'active',
  ChatStatus.closed: 'closed',
  ChatStatus.cancelled: 'cancelled',
  ChatStatus.unknown: 'unknown',
};
