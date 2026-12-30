import 'package:dgte_degrees/core/agency/current_agency.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'uptodown_page_provider.g.dart';

/// The app's page on Uptodown; null when it isn't there. It is `uptodown_page` in the agency's
/// folder (README.md, *Releasing*).
@riverpod
Uri? uptodownPage(Ref ref) => switch (currentAgency.uptodownPage) {
  final page? => Uri.parse(page),
  null => null,
};
