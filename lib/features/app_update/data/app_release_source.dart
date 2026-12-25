import 'package:dgte_degrees/core/agency/current_agency.dart';
import 'package:dgte_degrees/features/app_update/data/app_release.dart';
import 'package:dio/dio.dart';

/// Asks the landing page which version can be downloaded. Not through the API's client: this is
/// another host, which must never see the customer's token.
class AppReleaseSource {
  AppReleaseSource(this._dio);

  final Dio _dio;

  /// The agency's landing page (README.md, *The web landing page*).
  static final Uri address = Uri.parse(
    '${currentAgency.landingAddress}/app-version.json',
  );

  /// Null when there is none, or no answer: nothing to bother the customer with.
  Future<AppRelease?> latest() async {
    try {
      return AppRelease.read((await _dio.getUri<Object?>(address)).data);
    } on DioException {
      return null;
    }
  }
}
