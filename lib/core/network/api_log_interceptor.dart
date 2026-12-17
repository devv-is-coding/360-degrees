import 'package:dio/dio.dart';

/// Logs each API call in one line: method, path and status. Never headers, query strings or
/// bodies, which carry tokens, passwords and personal data. Added in debug builds only.
class ApiLogInterceptor extends Interceptor {
  ApiLogInterceptor({required this._log});

  final void Function(String line) _log;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    _log('→ ${options.method} ${options.uri.path}');
    handler.next(options);
  }

  @override
  void onResponse(
    Response<Object?> response,
    ResponseInterceptorHandler handler,
  ) {
    final options = response.requestOptions;
    _log('← ${response.statusCode} ${options.method} ${options.uri.path}');
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final options = err.requestOptions;
    final status = err.response?.statusCode ?? err.type.name;
    _log('× $status ${options.method} ${options.uri.path}');
    handler.next(err);
  }
}
