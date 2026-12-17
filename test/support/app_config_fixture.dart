import 'fixtures.dart';

/// The `data` of docs/API.md's `GET app-config` example, as a fresh mutable map.
Map<String, Object?> appConfigData() =>
    (fixture('app_config.json')! as Map<String, Object?>)['data']!
        as Map<String, Object?>;

/// [appConfigData] with some keys replaced, e.g. `{'features': <String>[]}`.
Map<String, Object?> appConfigDataWith(Map<String, Object?> changes) => {
  ...appConfigData(),
  ...changes,
};
