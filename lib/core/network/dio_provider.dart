import 'package:dgte_degrees/core/app_config/app_config_stale_signal.dart';
import 'package:dgte_degrees/core/auth/auth_interceptor.dart';
import 'package:dgte_degrees/core/auth/session_controller.dart';
import 'package:dgte_degrees/core/auth/session_state.dart';
import 'package:dgte_degrees/core/config/app_environment_provider.dart';
import 'package:dgte_degrees/core/network/api_log_interceptor.dart';
import 'package:dgte_degrees/core/network/app_key_interceptor.dart';
import 'package:dgte_degrees/core/network/dev_connection.dart';
import 'package:dgte_degrees/core/network/rate_limit_interceptor.dart';
import 'package:dgte_degrees/core/network/server_error_interceptor.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'dio_provider.g.dart';

/// Answers larger than this are parsed off the UI thread, so a long list cannot drop frames.
const int _isolateParseThreshold = 50 * 1024;

/// The configured [Dio] behind [ApiClient]: the agency's API base, JSON, bounded timeouts,
/// the app key, the session token, the 429 and server error policies, and in debug the dev
/// connection and a call log. Nothing outside `lib/core/network` uses it directly.
@Riverpod(keepAlive: true)
Dio dio(Ref ref) {
  final env = ref.watch(appEnvironmentProvider);
  final dio = Dio(
    BaseOptions(
      baseUrl: env.apiBase.toString(),
      connectTimeout: const Duration(seconds: 15),
      sendTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      // No default Content-Type: dio sets `application/json` on a request with a JSON body
      // only (docs/API.md, *Headers*). A GET has none, so it asks a browser for no more than it
      // must: in a build without an app key, the web landing page needs no CORS preflight.
    ),
  );
  dio.transformer = FusedTransformer(
    contentLengthIsolateThreshold: _isolateParseThreshold,
  );
  final appKey = env.appKey;
  if (appKey != null) {
    dio.interceptors.add(
      AppKeyInterceptor(apiBase: env.apiBase, appKey: appKey),
    );
  }
  dio.interceptors
    ..add(
      AuthInterceptor(
        apiBase: env.apiBase,
        token: () async =>
            switch (await ref.read(sessionControllerProvider.future)) {
              SignedIn(:final token) => token,
              SignedOut() => null,
            },
        onUnauthenticated: (sentToken) => ref
            .read(sessionControllerProvider.notifier)
            .tokenRejected(sentToken),
        onAppConfigStale: () =>
            ref.read(appConfigStaleSignalProvider.notifier).stale(),
      ),
    )
    ..add(RateLimitInterceptor(dio))
    ..add(ServerErrorInterceptor(dio));
  if (kDebugMode) dio.interceptors.add(ApiLogInterceptor(log: debugPrint));

  final devConnectHost = env.devConnectHost;
  if (devConnectHost != null && !kReleaseMode) {
    dio.httpClientAdapter = devConnectionAdapter(devConnectHost);
  }

  ref.onDispose(dio.close);
  return dio;
}
