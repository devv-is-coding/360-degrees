import 'package:dgte_degrees/core/network/api_error_mapper.dart';
import 'package:dgte_degrees/core/network/api_failure.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/fixtures.dart';

DioException badResponse(
  int status,
  Object? data, {
  Map<String, List<String>> headers = const {},
}) {
  final options = RequestOptions(path: 'anything');
  return DioException.badResponse(
    statusCode: status,
    requestOptions: options,
    response: Response<Object?>(
      requestOptions: options,
      statusCode: status,
      data: data,
      headers: Headers.fromMap(headers),
    ),
  );
}

Map<String, Object?> errorBody(
  String code,
  String message, [
  Map<String, Object?> extra = const {},
]) => {
  'error': {'code': code, 'message': message, ...extra},
};

void main() {
  group('mapDioException, refusals', () {
    test('error body maps to ApiRefusal with code and message', () {
      final failure = mapDioException(
        badResponse(403, fixture('errors/account_inactive.json')),
      );

      expect(
        failure,
        isA<ApiRefusal>()
            .having((f) => f.status, 'status', 403)
            .having((f) => f.code, 'code', 'account_inactive')
            .having(
              (f) => f.message,
              'message',
              'This account has been deactivated.',
            )
            .having((f) => f.extra, 'extra', isEmpty),
      );
    });

    test('extra keys inside error are kept', () {
      final failure = mapDioException(
        badResponse(
          409,
          errorBody('option_unavailable', 'Only 1 left.', {
            'requested': 3,
            'available': 1,
          }),
        ),
      );

      expect(
        failure,
        isA<ApiRefusal>().having((f) => f.extra, 'extra', {
          'requested': 3,
          'available': 1,
        }),
      );
    });

    test('unknown error code maps to ApiRefusal', () {
      final failure = mapDioException(
        badResponse(409, errorBody('something_new', 'A new kind of refusal.')),
      );

      expect(
        failure,
        isA<ApiRefusal>()
            .having((f) => f.code, 'code', 'something_new')
            .having((f) => f.message, 'message', 'A new kind of refusal.'),
      );
    });

    test('401 invalid_credentials is a refusal, not a lost session', () {
      final failure = mapDioException(
        badResponse(
          401,
          errorBody('invalid_credentials', 'Wrong email or password.'),
        ),
      );

      expect(
        failure,
        isA<ApiRefusal>().having((f) => f.code, 'code', 'invalid_credentials'),
      );
    });
  });

  group('mapDioException, validation', () {
    test('422 with errors maps to ApiValidation', () {
      final failure = mapDioException(
        badResponse(422, fixture('errors/validation.json')),
      );

      expect(
        failure,
        isA<ApiValidation>()
            .having(
              (f) => f.message,
              'message',
              'The email field is required. (and 1 more error)',
            )
            .having((f) => f.fieldErrors, 'fieldErrors', {
              'email': ['The email field is required.'],
              'device_name': ['The device name field is required.'],
            }),
      );
    });

    test('422 with error.code maps to ApiRefusal not ApiValidation', () {
      final failure = mapDioException(
        badResponse(
          422,
          errorBody('profile_incomplete', 'Fill in your profile first.', {
            'missing': ['phone'],
          }),
        ),
      );

      expect(
        failure,
        isA<ApiRefusal>()
            .having((f) => f.status, 'status', 422)
            .having((f) => f.code, 'code', 'profile_incomplete')
            .having((f) => f.extra, 'extra', {
              'missing': ['phone'],
            }),
      );
    });
  });

  group('mapDioException, codes the app acts on', () {
    test('401 unauthenticated maps to ApiUnauthenticated', () {
      final failure = mapDioException(
        badResponse(401, errorBody('unauthenticated', 'Sign in again.')),
      );

      expect(
        failure,
        isA<ApiUnauthenticated>().having(
          (f) => f.message,
          'message',
          'Sign in again.',
        ),
      );
    });

    test(
      '403 feature_not_in_plan maps to ApiFeatureNotInPlan with feature',
      () {
        final failure = mapDioException(
          badResponse(403, fixture('errors/feature_not_in_plan.json')),
        );

        expect(
          failure,
          isA<ApiFeatureNotInPlan>()
              .having((f) => f.feature, 'feature', 'chat')
              .having(
                (f) => f.message,
                'message',
                "The agency's plan does not include Chat.",
              ),
        );
      },
    );

    test('403 agency_read_only maps to ApiReadOnly', () {
      final failure = mapDioException(
        badResponse(
          403,
          errorBody('agency_read_only', 'The agency is paused.'),
        ),
      );

      expect(
        failure,
        isA<ApiReadOnly>().having(
          (f) => f.message,
          'message',
          'The agency is paused.',
        ),
      );
    });

    test('429 maps to ApiRateLimited with Retry-After', () {
      final failure = mapDioException(
        badResponse(
          429,
          errorBody('too_many_requests', 'Too many requests.'),
          headers: {
            'retry-after': ['17'],
          },
        ),
      );

      expect(
        failure,
        isA<ApiRateLimited>()
            .having(
              (f) => f.retryAfter,
              'retryAfter',
              const Duration(seconds: 17),
            )
            .having((f) => f.message, 'message', 'Too many requests.'),
      );
    });

    test('429 without a usable Retry-After waits a minute', () {
      for (final headers in [
        <String, List<String>>{},
        {
          'retry-after': ['soon'],
        },
      ]) {
        final failure = mapDioException(
          badResponse(
            429,
            errorBody('too_many_requests', 'Too many requests.'),
            headers: headers,
          ),
        );

        expect(
          failure,
          isA<ApiRateLimited>().having(
            (f) => f.retryAfter,
            'retryAfter',
            const Duration(minutes: 1),
          ),
        );
      }
    });

    test('503 maps to ApiUnavailable with its code', () {
      final failure = mapDioException(
        badResponse(
          503,
          errorBody('firebase_unavailable', 'Try again shortly.'),
        ),
      );

      expect(
        failure,
        isA<ApiUnavailable>()
            .having((f) => f.code, 'code', 'firebase_unavailable')
            .having((f) => f.message, 'message', 'Try again shortly.'),
      );
    });
  });

  group('mapDioException, bodies the app cannot read', () {
    test('non-json body maps to ApiUnexpected', () {
      final failure = mapDioException(
        badResponse(502, '<html><body>Bad Gateway</body></html>'),
      );

      expect(
        failure,
        isA<ApiUnexpected>().having((f) => f.status, 'status', 502),
      );
    });

    test('a body without error or errors maps to ApiUnexpected', () {
      final failure = mapDioException(
        badResponse(500, {'message': 'Server Error'}),
      );

      expect(
        failure,
        isA<ApiUnexpected>().having((f) => f.status, 'status', 500),
      );
    });

    test('an error with a non-string code maps to ApiUnexpected', () {
      final failure = mapDioException(
        badResponse(400, {
          'error': {'code': 12, 'message': 'odd'},
        }),
      );

      expect(failure, isA<ApiUnexpected>());
    });
  });

  group('mapDioException, no answer', () {
    test('connection errors and timeouts map to ApiNetworkFailure', () {
      final options = RequestOptions(path: 'anything');
      for (final e in [
        DioException.connectionError(
          requestOptions: options,
          reason: 'refused',
        ),
        DioException.connectionTimeout(
          timeout: const Duration(seconds: 15),
          requestOptions: options,
        ),
        DioException.receiveTimeout(
          timeout: const Duration(seconds: 30),
          requestOptions: options,
        ),
        DioException.sendTimeout(
          timeout: const Duration(seconds: 30),
          requestOptions: options,
        ),
        DioException.transformTimeout(
          timeout: const Duration(seconds: 30),
          requestOptions: options,
        ),
      ]) {
        expect(
          mapDioException(e),
          isA<ApiNetworkFailure>(),
          reason: e.type.name,
        );
      }
    });

    test('anything else maps to ApiUnexpected', () {
      final failure = mapDioException(
        DioException(
          requestOptions: RequestOptions(path: 'anything'),
          error: StateError('x'),
        ),
      );

      expect(
        failure,
        isA<ApiUnexpected>().having((f) => f.status, 'status', isNull),
      );
    });
  });
}
