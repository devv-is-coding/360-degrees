import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:url_launcher/url_launcher.dart';

part 'link_launcher_provider.g.dart';

/// Opens a link outside the page (a store, `mailto:`, `tel:`); true when it opened.
typedef LinkLauncher = Future<bool> Function(Uri link);

@riverpod
LinkLauncher linkLauncher(Ref ref) =>
    (link) => launchUrl(link, mode: LaunchMode.externalApplication);
