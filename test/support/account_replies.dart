import 'fake_api.dart';
import 'fixtures.dart';

/// docs/API.md's `GET me` example, with some keys replaced.
Map<String, Object?> me([Map<String, Object?> changes = const {}]) => {
  ...(fixture('account/me.json')! as Map<String, Object?>)['data']!
      as Map<String, Object?>,
  ...changes,
};

FakeReply meReply([Map<String, Object?> changes = const {}]) =>
    FakeReply.json(200, {'data': me(changes)});

/// What every sign-in answers.
FakeReply signedInReply([int status = 200]) => FakeReply.json(status, {
  'data': {'token': '12|Jm3k', 'user': me()},
});

FakeReply refusalReply(int status, String code, String message) =>
    FakeReply.json(status, {
      'error': {'code': code, 'message': message},
    });

FakeReply validationReply(Map<String, List<String>> errors) =>
    FakeReply.json(422, {'message': 'Check the form.', 'errors': errors});
