import 'dart:math';

import 'package:dgte_degrees/core/network/api_error_mapper.dart';
import 'package:dgte_degrees/core/network/api_failure.dart';
import 'package:dio/dio.dart';

/// Asks again when the server broke while answering a `GET` (`500` *Server Error*, a gateway's
/// `502`), up to [retries] times: such a failure is over in a moment, and would otherwise leave a
/// screen without its content until the customer reloads it.
///
/// The waits grow, and differ from one request to the next, so those that failed together don't
/// come back together. A write is never repeated: the server may have done it before it broke.
/// An error the API gives a code for (docs/API.md, *Error codes*) is an answer, not a fault, and
/// goes on to the caller at once.
class ServerErrorInterceptor extends Interceptor {
  ServerErrorInterceptor(
    this._dio, {
    Future<void> Function(Duration)? wait,
    double Function()? random,
  }) : _wait = wait ?? Future<void>.delayed,
       _random = random ?? Random().nextDouble;

  static const int retries = 2;

  /// The shortest first wait. Each wait is one to two times its shortest, and the next doubles.
  static const Duration firstWait = Duration(milliseconds: 500);

  /// The failures that pass by themselves; others (`501`) would only repeat.
  static const Set<int> _passing = {500, 502, 503, 504};

  static const String _triesKey = 'serverErrorRetries';

  final Dio _dio;
  final Future<void> Function(Duration) _wait;
  final double Function() _random;

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final options = err.requestOptions;
    final tries = options.extra[_triesKey] as int? ?? 0;
    if (tries >= retries ||
        options.method.toUpperCase() != 'GET' ||
        !_serverBroke(err.response)) {
      return handler.next(err);
    }

    await _wait(firstWait * ((1 << tries) * (1 + _random())));

    options.extra[_triesKey] = tries + 1;
    try {
      handler.resolve(await _dio.fetch<Object?>(options));
    } on DioException catch (retryError) {
      handler.next(retryError);
    }
  }

  bool _serverBroke(Response<Object?>? response) =>
      response != null &&
      _passing.contains(response.statusCode) &&
      mapErrorResponse(response) is ApiUnexpected;
}
