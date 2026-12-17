import 'package:dio/dio.dart';

/// The web has no sockets to redirect: run against a reachable agency domain instead.
HttpClientAdapter devConnectionAdapter(String connectHost) =>
    throw UnsupportedError('DEV_CONNECT_HOST is not supported on the web.');
