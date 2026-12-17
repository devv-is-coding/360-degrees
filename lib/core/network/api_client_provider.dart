import 'package:dgte_degrees/core/network/api_client.dart';
import 'package:dgte_degrees/core/network/dio_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'api_client_provider.g.dart';

/// The app's [ApiClient]. Repositories read this; tests override [dioProvider]'s adapter or
/// this provider.
@Riverpod(keepAlive: true)
ApiClient apiClient(Ref ref) => ApiClient(ref.watch(dioProvider));
