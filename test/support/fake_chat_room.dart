import 'dart:async';

import 'package:dgte_degrees/features/help/data/chat_message.dart';
import 'package:dgte_degrees/features/help/data/chat_room.dart';
import 'package:dgte_degrees/features/help/data/chat_room_failure.dart';
import 'package:dgte_degrees/features/help/data/chat_status.dart';

/// A [ChatRoom] in memory, moved on by the test.
class FakeChatRoom implements ChatRoom {
  @override
  bool hasSession = true;

  /// Why listening fails; null while it works.
  ChatRoomFailure? failure;

  /// Keeps [send] from finishing until it does.
  Future<void>? holdSend;

  /// Why sending fails; null while it works.
  ChatRoomFailure? sendFailure;

  /// What every new listener hears first, as Firestore gives what it has; null for nothing.
  ChatStatus? repeatStatus;

  final List<String> sent = [];

  final _statuses = StreamController<ChatStatus>.broadcast(sync: true);
  final _lists = StreamController<List<ChatMessage>>.broadcast(sync: true);
  List<ChatMessage> _messages = const [];

  void setStatus(ChatStatus status) => _statuses.add(status);

  /// Listening to the messages goes wrong, for now or for good.
  void breakMessages(ChatRoomProblem problem) =>
      _lists.addError(ChatRoomFailure(problem, 'x'));

  /// The agent writes [text].
  void hear(String text) => _add(text, isMine: false);

  void _add(String text, {required bool isMine}) {
    _messages = [
      ..._messages,
      ChatMessage(
        id: '${_messages.length}',
        text: text,
        isMine: isMine,
        sentAt: DateTime.utc(2026, 12, 18, 4, _messages.length),
      ),
    ];
    _lists.add(_messages);
  }

  @override
  Stream<ChatStatus> status(String path) async* {
    if (failure case final failure?) throw failure;
    if (repeatStatus case final status?) yield status;
    yield* _statuses.stream;
  }

  @override
  Stream<List<ChatMessage>> messages(String path) async* {
    if (failure case final failure?) throw failure;
    yield _messages;
    yield* _lists.stream;
  }

  @override
  Future<void> send(String path, String text) async {
    await holdSend;
    if (sendFailure case final failure?) throw failure;
    sent.add(text);
    _add(text, isMine: true);
  }
}
