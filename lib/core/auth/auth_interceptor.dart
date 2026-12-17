import 'package:dgte_degrees/core/network/api_error_mapper.dart';
import 'package:dgte_degrees/core/network/api_failure.dart';
import 'package:dio/dio.dart';

/// Adds the session token to requests for the agency's API, and reacts to the answers that
/// change what the app may do (docs/API.md, *Tokens*, *Plan features*, *Read-only agencies*).
///
/// - The `Authorization: Bearer` header goes only to the agency's own origin ([apiBase]'s
///   scheme, host and port), and never replaces one the caller set (a transfer token).
/// - `401 unauthenticated` for a request that carried the session token calls
///   [onUnauthenticated] with that token.
/// - `403 feature_not_in_plan` and `403 agency_read_only` call [onAppConfigStale], so the app
///   config is read again.
///
/// The failure itself still reaches the caller.
class AuthInterceptor extends Interceptor {
  AuthInterceptor({
    required this._apiBase,
    required this._token,
    required this._onUnauthenticated,
    required this._onAppConfigStale,
  });

  static const String _sentTokenKey = 'authSentToken';

  final Uri _apiBase;
  final Future<String?> Function() _token;
  final Future<void> Function(String sentToken) _onUnauthenticated;
  final void Function() _onAppConfigStale;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final hasOwn = options.headers.keys.any(
      (name) => name.toLowerCase() == 'authorization',
    );
    if (!hasOwn && _isAgencyOrigin(options.uri)) {
      final token = await _currentToken();
      if (token != null) {
        options.headers['Authorization'] = 'Bearer $token';
        options.extra[_sentTokenKey] = token;
      }
    }
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final response = err.response;
    if (response != null) {
      final failure = mapErrorResponse(response);
      final sentToken = err.requestOptions.extra[_sentTokenKey];
      if (failure is ApiUnauthenticated && sentToken is String) {
        await _onUnauthenticated(sentToken);
      } else if (failure is ApiFeatureNotInPlan || failure is ApiReadOnly) {
        _onAppConfigStale();
      }
    }
    handler.next(err);
  }

  Future<String?> _currentToken() async {
    try {
      return await _token();
    } on Object {
      // The session could not be read: send the request without a token.
      return null;
    }
  }

  bool _isAgencyOrigin(Uri uri) =>
      uri.scheme == _apiBase.scheme &&
      uri.host == _apiBase.host &&
      uri.port == _apiBase.port;
}
