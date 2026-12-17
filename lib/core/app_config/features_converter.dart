import 'package:dgte_degrees/core/app_config/feature.dart';
import 'package:json_annotation/json_annotation.dart';

/// Reads `features` into a set, dropping every name the app does not know, so a new plan
/// feature never breaks the app.
class FeaturesConverter implements JsonConverter<Set<Feature>, List<Object?>> {
  const FeaturesConverter();

  @override
  Set<Feature> fromJson(List<Object?> json) => {
    for (final name in json) ?Feature.fromApiName(name),
  };

  @override
  List<Object?> toJson(Set<Feature> object) => [
    for (final feature in object) feature.apiName,
  ];
}
