import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dgte_degrees/app/bootstrap/firestore_chat_room.dart';
import 'package:dgte_degrees/features/help/data/chat_room_failure.dart';
import 'package:dgte_degrees/features/help/data/chat_status.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';

const _path = 'chats/c1';

class _Metadata implements SnapshotMetadata {
  _Metadata({required this.isFromCache});

  @override
  final bool isFromCache;

  @override
  bool get hasPendingWrites => false;
}

class _Snapshot extends Fake implements QuerySnapshot<Map<String, dynamic>> {
  _Snapshot({required bool isFromCache})
    : metadata = _Metadata(isFromCache: isFromCache);

  @override
  final SnapshotMetadata metadata;

  @override
  List<QueryDocumentSnapshot<Map<String, dynamic>>> get docs => const [];
}

void main() {
  test('an empty answer without the server means offline, not empty', () {
    expect(
      () => FirestoreChatRoom.messagesIn(_Snapshot(isFromCache: true), 'bea'),
      throwsA(
        isA<ChatRoomFailure>().having(
          (failure) => failure.problem,
          'problem',
          ChatRoomProblem.offline,
        ),
      ),
    );
    expect(
      FirestoreChatRoom.messagesIn(_Snapshot(isFromCache: false), 'bea'),
      isEmpty,
    );
  });

  late FakeFirebaseFirestore firestore;
  late FirestoreChatRoom room;
  String? uid;

  setUp(() async {
    uid = 'bea';
    firestore = FakeFirebaseFirestore();
    room = FirestoreChatRoom(firestore: () => firestore, uid: () => uid);
    await firestore.doc(_path).set({
      'status': 'waiting',
      'customer_uid': 'bea',
      'staff_uid': null,
    });
  });

  test('follows the status', () async {
    final seen = <ChatStatus>[];
    final following = room.status(_path).listen(seen.add);
    await pumpEventQueue();
    await firestore.doc(_path).update({'status': 'active'});
    await pumpEventQueue();
    await firestore.doc(_path).update({'status': 'paused'});
    await pumpEventQueue();
    await following.cancel();
    expect(seen, [ChatStatus.waiting, ChatStatus.active, ChatStatus.unknown]);
  });

  test('sends exactly the fields the rules allow', () async {
    await room.send(_path, 'Hello');
    final sent = (await firestore.collection('$_path/messages').get())
        .docs
        .single
        .data();
    expect(sent.keys.toSet(), {'sender', 'text', 'sent_at'});
    expect(sent['sender'], 'bea');
    expect(sent['text'], 'Hello');
    expect(sent['sent_at'], isA<Timestamp>());
  });

  test('gives the messages oldest first, and who wrote them', () async {
    final messages = firestore.collection('$_path/messages');
    await messages.add({
      'sender': 'staff:22',
      'text': 'Second',
      'sent_at': Timestamp.fromDate(DateTime.utc(2026, 12, 18, 5)),
    });
    await messages.add({
      'sender': 'bea',
      'text': 'First',
      'sent_at': Timestamp.fromDate(DateTime.utc(2026, 12, 18, 4)),
    });
    final read = await room.messages(_path).first;
    expect(read.map((message) => message.text), ['First', 'Second']);
    expect(read.map((message) => message.isMine), [true, false]);
    expect(read.first.sentAt, DateTime.utc(2026, 12, 18, 4));
  });

  test('without a Firebase session nothing is sent', () async {
    uid = null;
    expect(room.hasSession, isFalse);
    await expectLater(
      room.send(_path, 'Hello'),
      throwsA(
        isA<ChatRoomFailure>().having(
          (failure) => failure.problem,
          'problem',
          ChatRoomProblem.refused,
        ),
      ),
    );
  });

  test('what goes wrong comes as a ChatRoomFailure', () async {
    for (final (code, problem) in [
      ('permission-denied', ChatRoomProblem.refused),
      ('unavailable', ChatRoomProblem.offline),
      ('internal', ChatRoomProblem.unavailable),
    ]) {
      final broken = FirestoreChatRoom(
        firestore: () =>
            throw FirebaseException(plugin: 'cloud_firestore', code: code),
        uid: () => 'bea',
      );
      final fails = throwsA(
        isA<ChatRoomFailure>().having((f) => f.problem, 'problem', problem),
      );
      await expectLater(broken.send(_path, 'Hello'), fails);
      await expectLater(broken.messages(_path).first, fails);
      await expectLater(broken.status(_path).first, fails);
    }
  });

  test('Firebase that never started is no session, not a crash', () {
    final broken = FirestoreChatRoom(
      firestore: () => firestore,
      uid: () => throw FirebaseException(plugin: 'core', code: 'no-app'),
    );
    expect(broken.hasSession, isFalse);
  });
}
