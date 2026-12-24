import 'package:dgte_degrees/features/app_update/data/app_release.dart';
import 'package:dgte_degrees/features/app_update/data/app_release_source.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'newer_release_provider.g.dart';

/// Whether this build looks for a newer one: only the Android app that customers install.
@Riverpod(keepAlive: true)
bool looksForReleases(Ref ref) =>
    kReleaseMode && !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

@Riverpod(keepAlive: true)
AppReleaseSource appReleaseSource(Ref ref) {
  const wait = Duration(seconds: 10);
  final dio = Dio(BaseOptions(connectTimeout: wait, receiveTimeout: wait));
  ref.onDispose(dio.close);
  return AppReleaseSource(dio);
}

/// The number of the version installed, such as `1.0.0`.
@Riverpod(keepAlive: true)
Future<String> installedVersion(Ref ref) async =>
    (await PackageInfo.fromPlatform()).version;

/// The version to offer the customer, asked for once each time the app starts; null when theirs
/// is the latest.
@Riverpod(keepAlive: true)
Future<AppRelease?> newerRelease(Ref ref) async {
  if (!ref.watch(looksForReleasesProvider)) return null;
  final release = await ref.watch(appReleaseSourceProvider).latest();
  if (release == null) return null;
  final installed = await ref.watch(installedVersionProvider.future);
  return release.isNewerThan(installed) ? release : null;
}
