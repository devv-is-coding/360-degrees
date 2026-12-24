import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_download_provider.g.dart';

/// Where the Android app can be downloaded; null until it is published, and the page then says
/// it is coming soon. Set it together with `web/app-version.json` (README.md, *Releasing*).
@riverpod
Uri? appDownload(Ref ref) => null;
