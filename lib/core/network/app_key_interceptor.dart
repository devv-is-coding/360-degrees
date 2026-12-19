import 'package:dio/dio.dart';

/// Sends the app key with every request for the agency's API, sign-in included
/// (docs/API.md, *The app key*). Without it, a backend that has a key set answers
/// `403 invalid_app_key`.
///
/// The key goes only to the agency's own origin. It keeps out casual callers and is no proof of
/// who is asking: it ships inside the app and the landing page, where it can be read. What a
/// customer may see still depends on their session token alone.
class AppKeyInterceptor extends Interceptor {
  AppKeyInterceptor({required this._apiBase, required this._appKey});

  final Uri _apiBase;
  final String _appKey;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (options.uri.origin == _apiBase.origin) {
      options.headers['X-App-Key'] = _appKey;
    }
    handler.next(options);
  }
}
