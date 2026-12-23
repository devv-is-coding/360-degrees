import 'dart:ui';

import 'package:dgte_degrees/core/app_config/branding_converter.dart';
import 'package:dgte_degrees/core/app_config/hex_color_converter.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'branding.freezed.dart';
part 'branding.g.dart';

/// `app-config`'s `branding`: always complete, the platform's defaults filling any gap.
/// [logoUrl] is null when there is no logo: use the app's own icon.
/// Read it with [BrandingConverter], which stands in for values the app cannot use.
@freezed
abstract class Branding with _$Branding {
  const factory Branding({
    required String displayName,
    required Uri? logoUrl,
    @HexColorConverter() required Color primaryColor,
    @HexColorConverter() required Color accentColor,
  }) = _Branding;

  factory Branding.fromJson(Map<String, Object?> json) =>
      _$BrandingFromJson(json);
}
