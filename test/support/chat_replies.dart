import 'fake_api.dart';
import 'fixtures.dart';

/// docs/API.md's chat example, with some keys replaced.
Map<String, Object?> chat([Map<String, Object?> changes = const {}]) => {
  ...fixture('chat.json')! as Map<String, Object?>,
  ...changes,
};

/// The keys of a chat nobody has taken yet, asked for a minute before the tests' moment.
const Map<String, Object?> waiting = {
  'status': 'waiting',
  'accepted_by': null,
  'accepted_at': null,
  'created_at': '2026-12-18T03:59:00+00:00',
};

FakeReply chatReply([
  Map<String, Object?> changes = const {},
  int status = 200,
]) => FakeReply.json(status, {'data': chat(changes)});

/// `GET chat-requests/current` without an open chat.
const FakeReply noChatReply = FakeReply.json(200, {'data': null});

FakeReply assistantContextReply() =>
    FakeReply.json(200, {'data': fixture('assistant_context.json')});
