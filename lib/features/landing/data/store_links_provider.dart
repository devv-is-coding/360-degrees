import 'package:dgte_degrees/features/landing/data/store_links.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'store_links_provider.g.dart';

/// The app's store links. Neither store lists the app yet; set each link here once it does.
@riverpod
StoreLinks storeLinks(Ref ref) => const StoreLinks();
