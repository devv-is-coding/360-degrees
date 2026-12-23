import 'package:dgte_degrees/core/network/api_error_mapper.dart';
import 'package:dgte_degrees/core/network/api_failure.dart';
import 'package:dgte_degrees/core/network/idempotency.dart';
import 'package:dio/dio.dart';

/// Handles `429 too_many_requests` (docs/API.md, *Rate limits*): waits `Retry-After` and
/// retries **once**, but only a request that is safe to repeat: a `GET`, or a request carrying
/// an `Idempotency-Key`. Anything else, a second `429`, and a wait over [maxWait], which would
/// look like a screen that hangs, goes on to the caller as [ApiRateLimited].
class RateLimitInterceptor extends Interceptor {
  RateLimitInterceptor(this._dio, {Future<void> Function(Duration)? wait})
    : _wait = wait ?? Future<void>.delayed;

  static const Duration maxWait = Duration(seconds: 60);

  static const String _retriedKey = 'rateLimitRetried';

  final Dio _dio;
  final Future<void> Function(Duration) _wait;

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final response = err.response;
    final options = err.requestOptions;
    if (response == null ||
        response.statusCode != 429 ||
        options.extra[_retriedKey] == true ||
        !_safeToRepeat(options)) {
      return handler.next(err);
    }

    final failure = mapErrorResponse(response);
    final retryAfter = failure is ApiRateLimited
        ? failure.retryAfter
        : defaultRetryAfter;
    if (retryAfter > maxWait) return handler.next(err);
    await _wait(retryAfter);

    options.extra[_retriedKey] = true;
    try {
      handler.resolve(await _dio.fetch<Object?>(options));
    } on DioException catch (retryError) {
      handler.next(retryError);
    }
  }

  bool _safeToRepeat(RequestOptions options) =>
      options.method.toUpperCase() == 'GET' ||
      options.headers.keys.any(
        (name) => name.toLowerCase() == IdempotencyKey.headerName.toLowerCase(),
      );
}
