import 'package:dgte_degrees/core/network/api_error_mapper.dart';
import 'package:dgte_degrees/core/network/api_failure.dart';
import 'package:dgte_degrees/core/network/api_page.dart';
import 'package:dio/dio.dart';

/// The one way the app talks to the agency's API (docs/API.md).
///
/// Paths are relative to the API base (`app-config`, `bookings/BK-1/cancel`). A call returns
/// what [decode] makes of the answer's `data`, and throws only [ApiFailure]: an answer the
/// app cannot read, including one [decode] rejects, is an [ApiUnexpected], never a crash.
class ApiClient {
  ApiClient(this._dio);

  final Dio _dio;

  Future<T> get<T>(
    String path, {
    Map<String, Object?>? query,
    Map<String, String>? headers,
    required T Function(Object? data) decode,
  }) async => _decodeData(
    await send('GET', path, query: query, headers: headers),
    decode,
  );

  Future<T> post<T>(
    String path, {
    Object? body,
    Map<String, String>? headers,
    required T Function(Object? data) decode,
  }) async => _decodeData(
    await send('POST', path, body: body, headers: headers),
    decode,
  );

  Future<T> patch<T>(
    String path, {
    Object? body,
    Map<String, String>? headers,
    required T Function(Object? data) decode,
  }) async => _decodeData(
    await send('PATCH', path, body: body, headers: headers),
    decode,
  );

  Future<T> put<T>(
    String path, {
    Object? body,
    Map<String, String>? headers,
    required T Function(Object? data) decode,
  }) async => _decodeData(
    await send('PUT', path, body: body, headers: headers),
    decode,
  );

  /// One page of a list (docs/API.md, *Lists*): [pathOrUrl] is a path for the first page
  /// (with [query] for its filters), then the previous page's [ApiPage.next].
  ///
  /// A next link is followed only on the agency's own origin, so the session token never
  /// goes anywhere else; any other origin is an [ApiUnexpected], with nothing sent.
  Future<ApiPage<T>> getPage<T>(
    String pathOrUrl, {
    Map<String, Object?>? query,
    required T Function(Map<String, Object?> json) item,
  }) async {
    final target = Uri.parse(pathOrUrl);
    if (target.hasScheme) {
      final base = Uri.parse(_dio.options.baseUrl);
      if (target.scheme != base.scheme ||
          target.host != base.host ||
          target.port != base.port) {
        throw ApiUnexpected(
          status: null,
          message: 'Next link on another origin: ${target.origin}',
        );
      }
    }

    final response = await send(
      'GET',
      pathOrUrl,
      query: target.hasScheme ? null : query,
    );
    return _decode(response, (body) {
      final data = body['data']! as List<Object?>;
      final links = body['links'] as Map<String, Object?>? ?? const {};
      final meta = body['meta'] as Map<String, Object?>? ?? const {};
      final items = [
        for (final json in data) item(json! as Map<String, Object?>),
      ];
      final next = links['next'] as String?;
      return ApiPage<T>(
        items: items,
        next: next == null ? null : Uri.parse(next),
        total: meta['total'] as int? ?? items.length,
        meta: meta,
      );
    });
  }

  /// A `DELETE` whose answer has nothing the app needs.
  Future<void> delete(String path) async {
    await send('DELETE', path);
  }

  /// A `DELETE` that answers with what it changed.
  Future<T> deleteAndRead<T>(
    String path, {
    Map<String, String>? headers,
    required T Function(Object? data) decode,
  }) async => _decodeData(await send('DELETE', path, headers: headers), decode);

  /// A `PUT` whose answer has nothing the app needs, such as `me/password`.
  Future<void> putNoContent(String path, {Object? body}) async {
    await send('PUT', path, body: body);
  }

  /// A `POST` whose answer has nothing the app needs, such as `auth/logout`.
  Future<void> postNoContent(
    String path, {
    Object? body,
    Map<String, String>? headers,
  }) async {
    await send('POST', path, body: body, headers: headers);
  }

  /// Sends one request and returns the whole answer, for callers that need more than `data`
  /// (a list's `links` and `meta`). Throws only [ApiFailure].
  Future<Response<Object?>> send(
    String method,
    String path, {
    Map<String, Object?>? query,
    Object? body,
    Map<String, String>? headers,
  }) async {
    try {
      return await _dio.request<Object?>(
        path,
        data: body,
        queryParameters: query,
        options: Options(
          method: method,
          headers: {Headers.acceptHeader: Headers.jsonContentType, ...?headers},
        ),
      );
    } on DioException catch (e, stackTrace) {
      Error.throwWithStackTrace(mapDioException(e), stackTrace);
    }
  }

  T _decodeData<T>(
    Response<Object?> response,
    T Function(Object? data) decode,
  ) => _decode(response, (body) => decode(body['data']));

  /// Runs [decode] on the answer's body, which must be an object with `data`. Anything that
  /// fails, a missing key, a wrong type or [decode] itself, becomes an [ApiUnexpected].
  T _decode<T>(
    Response<Object?> response,
    T Function(Map<String, Object?> body) decode,
  ) {
    final body = response.data;
    if (body is! Map<String, Object?> || !body.containsKey('data')) {
      throw ApiUnexpected(
        status: response.statusCode,
        message: 'Answer without data: ${response.requestOptions.uri.path}',
      );
    }
    try {
      return decode(body);
    } on Object catch (e, stackTrace) {
      Error.throwWithStackTrace(
        ApiUnexpected(
          status: response.statusCode,
          message: 'Could not decode ${response.requestOptions.uri.path}: $e',
        ),
        stackTrace,
      );
    }
  }
}
