import 'package:dgte_degrees/features/intro/data/intro_preload.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'intro_preload_provider.g.dart';

/// The opening animation to play, or null for none. `lib/main.dart` puts it in, so only the
/// customer app has one: not the landing page, nor tests of other things.
@Riverpod(keepAlive: true)
IntroPreload? introPreload(Ref ref) => null;
