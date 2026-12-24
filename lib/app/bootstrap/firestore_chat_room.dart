import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dgte_degrees/features/help/data/chat_message.dart';
import 'package:dgte_degrees/features/help/data/chat_room.dart';
import 'package:dgte_degrees/features/help/data/chat_room_failure.dart';
import 'package:dgte_degrees/features/help/data/chat_status.dart';
import 'package:flutter/foundation.dart';

/// The [ChatRoom] of the app, on Firestore. Only `lib/main.dart` names it.
///
/// tenant-platform's `firestore.rules` decide who may do what: a message has exactly the fields
/// `sender`, `text` and `sent_at`, and `sent_at` is the server's time.
class FirestoreChatRoom implements ChatRoom {
  FirestoreChatRoom({required this._firestore, required this._uid});

  /// Read late: Firebase may not have started.
  final FirebaseFirestore Function() _firestore;

  /// The Firebase uid of the customer signed in; null without one.
  final String? Function() _uid;

  @override
  bool get hasSession {
    try {
      return _uid() != null;
    } on FirebaseException {
      return false;
    }
  }

  @override
  Stream<ChatStatus> status(String path) => _guard(
    () => _firestore()
        .doc(path)
        .snapshots()
        .map((chat) => ChatStatus.fromName(chat.data()?['status'])),
  );

  @override
  Stream<List<ChatMessage>> messages(String path) => _guard(() {
    final me = _uid();
    return _messages(path)
        .orderBy('sent_at')
        // Also when only the server's word on them is new: an empty chat has nothing else.
        .snapshots(includeMetadataChanges: true)
        .map((messages) => messagesIn(messages, me));
  });

  /// The messages in [snapshot], as [me] sees them. Without a connection Firestore gives what
  /// it has on the phone, which is nothing: that is no empty chat, so it throws, and the
  /// messages follow once the phone is online.
  @visibleForTesting
  static List<ChatMessage> messagesIn(
    QuerySnapshot<Map<String, dynamic>> snapshot,
    String? me,
  ) {
    if (snapshot.docs.isEmpty && snapshot.metadata.isFromCache) {
      throw const ChatRoomFailure(ChatRoomProblem.offline, 'Nothing cached');
    }
    return [
      for (final message in snapshot.docs)
        ChatMessage(
          id: message.id,
          text: '${message.data()['text']}',
          isMine: message.data()['sender'] == me,
          sentAt: switch (message.data()['sent_at']) {
            final Timestamp sentAt => sentAt.toDate().toUtc(),
            _ => null,
          },
        ),
    ];
  }

  @override
  Future<void> send(String path, String text) async {
    try {
      final me = _uid();
      if (me == null) {
        throw const ChatRoomFailure(ChatRoomProblem.refused, 'No session');
      }
      await _messages(path).add({
        'sender': me,
        'text': text,
        'sent_at': FieldValue.serverTimestamp(),
      });
    } on Exception catch (e) {
      throw _failure(e);
    }
  }

  CollectionReference<Map<String, dynamic>> _messages(String path) =>
      _firestore().doc(path).collection('messages');

  static Stream<T> _guard<T>(Stream<T> Function() open) async* {
    try {
      yield* open().handleError((Object e) => throw _failure(e));
    } on Exception catch (e) {
      throw _failure(e);
    }
  }

  static ChatRoomFailure _failure(Object error) => switch (error) {
    ChatRoomFailure() => error,
    FirebaseException(:final code) => ChatRoomFailure(switch (code) {
      'permission-denied' || 'unauthenticated' => ChatRoomProblem.refused,
      'unavailable' || 'deadline-exceeded' => ChatRoomProblem.offline,
      _ => ChatRoomProblem.unavailable,
    }, code),
    _ => ChatRoomFailure(ChatRoomProblem.unavailable, '${error.runtimeType}'),
  };
}

/// Firestore for the chats. It keeps nothing on the phone: the next person to use it must not
/// find the last one's messages.
FirebaseFirestore chatFirestore() {
  final firestore = FirebaseFirestore.instance;
  if (firestore.settings.persistenceEnabled != false) {
    firestore.settings = const Settings(persistenceEnabled: false);
  }
  return firestore;
}
