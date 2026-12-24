import 'package:dgte_degrees/core/network/api_client_provider.dart';
import 'package:dgte_degrees/features/wishlist/data/wishlist_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'wishlist_repository_provider.g.dart';

@Riverpod(keepAlive: true)
WishlistRepository wishlistRepository(Ref ref) =>
    WishlistRepository(ref.watch(apiClientProvider));
