import 'package:dgte_degrees/core/agency/current_agency.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_download_provider.g.dart';

/// Where the Android app can be downloaded; null until it is published, and the page then says
/// it is coming soon. It is `download_page` in the agency's folder (README.md, *Releasing*).
@riverpod
Uri? appDownload(Ref ref) => switch (currentAgency.downloadPage) {
  final page? => Uri.parse(page),
  null => null,
};
