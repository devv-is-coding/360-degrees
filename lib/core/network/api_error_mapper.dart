import 'package:dgte_degrees/core/network/api_failure.dart';
import 'package:dio/dio.dart';

/// How long to wait after a `429` that has no usable `Retry-After`: the API's rate limits are
/// counted per minute (docs/API.md, *Rate limits*).
const Duration defaultRetryAfter = Duration(minutes: 1);

/// Turns any [DioException] into the [ApiFailure] it stands for, following docs/API.md
/// (*Errors*, *Validation (422)*, *Rate limits*, *Plan features*, *Read-only agencies*,
/// *Error codes*).
ApiFailure mapDioException(DioException e) {
  switch (e.type) {
    case DioExceptionType.connectionError:
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.sendTimeout:
    case DioExceptionType.receiveTimeout:
    case DioExceptionType.transformTimeout:
      return ApiNetworkFailure('${e.type.name}: ${e.message ?? e.error}');
    case DioExceptionType.badResponse:
      final response = e.response;
      if (response != null) return mapErrorResponse(response);
    case DioExceptionType.badCertificate:
    case DioExceptionType.cancel:
    case DioExceptionType.unknown:
      break;
  }
  return ApiUnexpected(
    status: e.response?.statusCode,
    message: '${e.type.name}: ${e.message ?? e.error}',
  );
}

/// Turns an error answer (any status the API uses for a refusal) into its [ApiFailure].
ApiFailure mapErrorResponse(Response<Object?> response) {
  final status = response.statusCode ?? 0;
  final body = response.data;

  if (body is Map<String, Object?>) {
    final error = body['error'];
    if (error is Map<String, Object?>) {
      final code = error['code'];
      final message = error['message'];
      if (code is String && message is String) {
        return _refusal(status, code, message, error, response.headers);
      }
    } else if (status == 422) {
      final validation = _validation(body);
      if (validation != null) return validation;
    }
  }

  if (status == 429) {
    return ApiRateLimited(
      retryAfter: _retryAfter(response.headers),
      message: 'Too many requests.',
    );
  }
  return ApiUnexpected(
    status: status,
    message: 'Unreadable error body (HTTP $status).',
  );
}

ApiFailure _refusal(
  int status,
  String code,
  String message,
  Map<String, Object?> error,
  Headers headers,
) {
  if (status == 429 || code == 'too_many_requests') {
    return ApiRateLimited(retryAfter: _retryAfter(headers), message: message);
  }
  if (status == 503) return ApiUnavailable(code: code, message: message);
  switch (code) {
    case 'unauthenticated':
      return ApiUnauthenticated(message);
    case 'agency_read_only':
      return ApiReadOnly(message);
    case 'feature_not_in_plan':
      final feature = error['feature'];
      if (feature is String) {
        return ApiFeatureNotInPlan(feature: feature, message: message);
      }
  }
  return ApiRefusal(
    status: status,
    code: code,
    message: message,
    extra: {
      for (final entry in error.entries)
        if (entry.key != 'code' && entry.key != 'message')
          entry.key: entry.value,
    },
  );
}

ApiValidation? _validation(Map<String, Object?> body) {
  final errors = body['errors'];
  final message = body['message'];
  if (errors is! Map<String, Object?>) return null;
  return ApiValidation(
    message: message is String ? message : '',
    fieldErrors: {
      for (final entry in errors.entries)
        if (entry.value case final List<Object?> messages)
          entry.key: [
            for (final m in messages)
              if (m is String) m,
          ],
    },
  );
}

Duration _retryAfter(Headers headers) {
  final seconds = int.tryParse(headers.value('retry-after')?.trim() ?? '');
  if (seconds == null || seconds < 0) return defaultRetryAfter;
  return Duration(seconds: seconds);
}
