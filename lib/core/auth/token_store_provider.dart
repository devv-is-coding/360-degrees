import 'package:dgte_degrees/core/auth/secure_token_store.dart';
import 'package:dgte_degrees/core/auth/token_store.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'token_store_provider.g.dart';

/// The app's [TokenStore]. Tests override it with one in memory.
@Riverpod(keepAlive: true)
TokenStore tokenStore(Ref ref) => SecureTokenStore();
