import 'package:dgte_degrees/core/network/api_client_provider.dart';
import 'package:dgte_degrees/features/catalog/data/catalog_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'catalog_repository_provider.g.dart';

@Riverpod(keepAlive: true)
CatalogRepository catalogRepository(Ref ref) =>
    CatalogRepository(ref.watch(apiClientProvider));
