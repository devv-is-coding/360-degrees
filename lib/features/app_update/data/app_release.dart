import 'package:flutter/foundation.dart';

/// The app version that can be downloaded, as `web/app-version.json` on the landing page says.
@immutable
class AppRelease {
  const AppRelease({required this.version, required this.url});

  /// Reads the file's [json]; null when it is not one, or names no page to download from, as
  /// before the first release. Only a secure page counts: an app is installed from it.
  static AppRelease? read(Object? json) {
    if (json case {'version': final String version, 'url': final String url}) {
      final page = Uri.tryParse(url);
      if (page != null && page.isScheme('https') && page.host.isNotEmpty) {
        return AppRelease(version: version, url: page);
      }
    }
    return null;
  }

  /// Its number, such as `1.2.0`.
  final String version;
  final Uri url;

  /// Whether it is later than the version [installed]; false when either cannot be read.
  bool isNewerThan(String installed) {
    final (mine, theirs) = (_parts(version), _parts(installed));
    if (mine == null || theirs == null) return false;
    for (var i = 0; i < mine.length || i < theirs.length; i++) {
      final difference =
          (mine.elementAtOrNull(i) ?? 0) - (theirs.elementAtOrNull(i) ?? 0);
      if (difference != 0) return difference > 0;
    }
    return false;
  }

  static List<int>? _parts(String version) {
    final parts = [for (final part in version.split('.')) int.tryParse(part)];
    return parts.contains(null) ? null : parts.nonNulls.toList();
  }
}
