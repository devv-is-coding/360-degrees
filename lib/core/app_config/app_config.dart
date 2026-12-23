import 'package:dgte_degrees/core/app_config/agency_info.dart';
import 'package:dgte_degrees/core/app_config/branding.dart';
import 'package:dgte_degrees/core/app_config/branding_converter.dart';
import 'package:dgte_degrees/core/app_config/contacts.dart';
import 'package:dgte_degrees/core/app_config/feature.dart';
import 'package:dgte_degrees/core/app_config/features_converter.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_config.freezed.dart';
part 'app_config.g.dart';

/// `GET app-config` (docs/API.md): how the app looks, whom to contact, and what the agency's
/// plan includes. Read on every launch, before anything else.
@freezed
abstract class AppConfig with _$AppConfig {
  const factory AppConfig({
    required AgencyInfo agency,
    @BrandingConverter() required Branding branding,
    required Contacts contacts,
    required String currency,
    @FeaturesConverter() required Set<Feature> features,
  }) = _AppConfig;

  const AppConfig._();

  factory AppConfig.fromJson(Map<String, Object?> json) =>
      _$AppConfigFromJson(json);

  /// Whether the plan includes [feature]: hide every screen whose feature is missing.
  bool hasFeature(Feature feature) => features.contains(feature);
}
