import 'package:dgte_degrees/app/provider_retry.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';

/// A [ProviderContainer] for a test, with the app's retry policy ([noProviderRetry]), and
/// disposed when the test ends.
ProviderContainer testContainer({List<Override> overrides = const []}) =>
    ProviderContainer.test(overrides: overrides, retry: noProviderRetry);
