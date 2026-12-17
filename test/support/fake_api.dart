import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';

/// One answer the [FakeApi] gives.
sealed class FakeReply {
  const FakeReply();

  /// A JSON answer, `Content-Type: application/json`.
  const factory FakeReply.json(
    int status,
    Object? body, {
    Map<String, List<String>> headers,
  }) = _JsonReply;

  /// A plain-text or HTML answer, as a broken proxy might send.
  const factory FakeReply.text(int status, String body) = _TextReply;

  /// No answer: the connection fails, as dio's IO adapter reports a refused or dropped socket.
  const factory FakeReply.connectionError() = _ConnectionErrorReply;
}

final class _JsonReply extends FakeReply {
  const _JsonReply(this.status, this.body, {this.headers = const {}});
  final int status;
  final Object? body;
  final Map<String, List<String>> headers;
}

final class _TextReply extends FakeReply {
  const _TextReply(this.status, this.body);
  final int status;
  final String body;
}

final class _ConnectionErrorReply extends FakeReply {
  const _ConnectionErrorReply();
}

/// A dio [HttpClientAdapter] for tests: answers by method and path (relative to the API base,
/// e.g. `GET app-config`), and records every request it receives.
///
/// Replies for one route are given in order; the last one repeats. A request to a route with
/// no reply fails the test with a 599 answer naming the route.
class FakeApi implements HttpClientAdapter {
  FakeApi({this.basePath = '/api/v1/'});

  /// The path every route is relative to.
  final String basePath;

  /// Every request received, in order.
  final List<RequestOptions> requests = [];

  final Map<String, List<FakeReply>> _routes = {};

  /// Queues [replies] for `method path`, e.g. `on('GET', 'app-config', ...)`.
  void on(String method, String path, List<FakeReply> replies) {
    _routes['${method.toUpperCase()} $path'] = [...replies];
  }

  /// The requests received for `method path`.
  List<RequestOptions> requestsTo(String method, String path) => [
    for (final r in requests)
      if (_routeOf(r) == '${method.toUpperCase()} $path') r,
  ];

  String _routeOf(RequestOptions options) {
    final path = options.uri.path;
    final relative = path.startsWith(basePath)
        ? path.substring(basePath.length)
        : path;
    return '${options.method.toUpperCase()} $relative';
  }

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    final route = _routeOf(options);
    final queue = _routes[route];
    if (queue == null || queue.isEmpty) {
      return ResponseBody.fromString('No fake reply for $route', 599);
    }
    final reply = queue.length > 1 ? queue.removeAt(0) : queue.single;
    switch (reply) {
      case _JsonReply(:final status, :final body, :final headers):
        return ResponseBody.fromString(
          jsonEncode(body),
          status,
          headers: {
            Headers.contentTypeHeader: [Headers.jsonContentType],
            ...headers,
          },
        );
      case _TextReply(:final status, :final body):
        return ResponseBody.fromString(
          body,
          status,
          headers: {
            Headers.contentTypeHeader: ['text/html; charset=utf-8'],
          },
        );
      case _ConnectionErrorReply():
        throw DioException.connectionError(
          requestOptions: options,
          reason: 'Connection refused (fake)',
        );
    }
  }

  @override
  void close({bool force = false}) {}
}
