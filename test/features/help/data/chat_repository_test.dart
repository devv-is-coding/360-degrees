import 'package:dgte_degrees/core/network/api_client.dart';
import 'package:dgte_degrees/core/network/api_failure.dart';
import 'package:dgte_degrees/features/help/data/chat_repository.dart';
import 'package:dgte_degrees/features/help/data/chat_status.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../support/account_replies.dart';
import '../../../support/chat_replies.dart';
import '../../../support/fake_api.dart';

void main() {
  late FakeApi api;
  late ChatRepository repository;

  setUp(() {
    api = FakeApi();
    repository = ChatRepository(
      ApiClient(
        Dio(BaseOptions(baseUrl: 'https://agency.example/api/v1/'))
          ..httpClientAdapter = api,
      ),
    );
  });

  test("reads docs/API.md's chat", () async {
    api.on('GET', 'chat-requests/current', [chatReply()]);
    final chat = (await repository.current())!;
    expect(chat.status, ChatStatus.active);
    expect(chat.firestorePath, 'chats/9b2f6c1e-4d7a-4b8e-9f3a-2c5d8e1f7a40');
    expect(chat.openingMessage, 'Can I bring my dog on the Apo Island trip?');
    expect(chat.agentName, 'Ana');
    expect(chat.createdAt, DateTime.utc(2026, 12, 12, 3, 15));
    expect(chat.isOpen, isTrue);
  });

  test('there may be none open', () async {
    api.on('GET', 'chat-requests/current', [noChatReply]);
    expect(await repository.current(), isNull);
  });

  test('an unknown status parses to unknown, and is not open', () async {
    api.on('GET', 'chat-requests/current', [
      chatReply({'status': 'escalated', 'accepted_by': null}),
    ]);
    final chat = (await repository.current())!;
    expect(chat.status, ChatStatus.unknown);
    expect(chat.isOpen, isFalse);
    expect(chat.agentName, isNull);
  });

  test('asks for, withdraws and ends a chat', () async {
    api
      ..on('POST', 'chat-requests', [chatReply(waiting, 201)])
      ..on('DELETE', 'chat-requests/c1', [
        chatReply({'status': 'cancelled'}),
      ])
      ..on('POST', 'chat-requests/c1/close', [
        chatReply({'status': 'closed'}),
      ]);
    expect((await repository.open('Hello')).status, ChatStatus.waiting);
    expect(api.requestsTo('POST', 'chat-requests').single.data, {
      'message': 'Hello',
    });
    expect((await repository.withdraw('c1')).status, ChatStatus.cancelled);
    expect((await repository.close('c1')).status, ChatStatus.closed);
  });

  test('refusals keep their code', () async {
    api.on('POST', 'chat-requests', [
      refusalReply(422, 'profile_incomplete', 'Add your number.'),
    ]);
    await expectLater(
      repository.open('Hello'),
      throwsA(
        isA<ApiRefusal>().having(
          (refusal) => refusal.code,
          'code',
          ChatRepository.profileIncomplete,
        ),
      ),
    );
  });
}
