import 'dart:io';

import 'package:dio/dio.dart';
import 'package:dio/io.dart';

/// An adapter that opens every connection to [connectHost], on the URL's port, while the URL,
/// and so the `Host` header, keeps the agency domain. With `adb reverse tcp:8000 tcp:8000` a
/// phone or emulator reaches the local Docker stack, which routes agencies by `Host`.
///
/// Plain http only: [AppEnvironment] refuses a dev host with https, and a release build
/// refuses a dev host at all.
HttpClientAdapter devConnectionAdapter(String connectHost) =>
    IOHttpClientAdapter(
      createHttpClient: () =>
          HttpClient()
            ..connectionFactory = (uri, proxyHost, proxyPort) =>
                Socket.startConnect(connectHost, uri.port),
    );
