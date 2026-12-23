// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AppConfig {

 AgencyInfo get agency;@BrandingConverter() Branding get branding; Contacts get contacts; String get currency;@FeaturesConverter() Set<Feature> get features;
/// Create a copy of AppConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppConfigCopyWith<AppConfig> get copyWith => _$AppConfigCopyWithImpl<AppConfig>(this as AppConfig, _$identity);

  /// Serializes this AppConfig to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AppConfig;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppConfig&&(identical(other.agency, _this.agency) || other.agency == _this.agency)&&(identical(other.branding, _this.branding) || other.branding == _this.branding)&&(identical(other.contacts, _this.contacts) || other.contacts == _this.contacts)&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&const DeepCollectionEquality().equals(other.features, _this.features));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AppConfig;
  return Object.hash(runtimeType,_this.agency,_this.branding,_this.contacts,_this.currency,const DeepCollectionEquality().hash(_this.features));
}

@override
String toString() {
  final _this = this as AppConfig;
  return 'AppConfig(agency: ${_this.agency}, branding: ${_this.branding}, contacts: ${_this.contacts}, currency: ${_this.currency}, features: ${_this.features})';
}


}

/// @nodoc
abstract mixin class $AppConfigCopyWith<$Res>  {
  factory $AppConfigCopyWith(AppConfig value, $Res Function(AppConfig) _then) = _$AppConfigCopyWithImpl;
@useResult
$Res call({
 AgencyInfo agency,@BrandingConverter() Branding branding, Contacts contacts, String currency,@FeaturesConverter() Set<Feature> features
});


$AgencyInfoCopyWith<$Res> get agency;$BrandingCopyWith<$Res> get branding;$ContactsCopyWith<$Res> get contacts;

}
/// @nodoc
class _$AppConfigCopyWithImpl<$Res>
    implements $AppConfigCopyWith<$Res> {
  _$AppConfigCopyWithImpl(this._self, this._then);

  final AppConfig _self;
  final $Res Function(AppConfig) _then;

/// Create a copy of AppConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? agency = null,Object? branding = null,Object? contacts = null,Object? currency = null,Object? features = null,}) {
  return _then(AppConfig(
agency: null == agency ? _self.agency : agency // ignore: cast_nullable_to_non_nullable
as AgencyInfo,branding: null == branding ? _self.branding : branding // ignore: cast_nullable_to_non_nullable
as Branding,contacts: null == contacts ? _self.contacts : contacts // ignore: cast_nullable_to_non_nullable
as Contacts,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,features: null == features ? _self.features : features // ignore: cast_nullable_to_non_nullable
as Set<Feature>,
  ));
}
/// Create a copy of AppConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AgencyInfoCopyWith<$Res> get agency {
  
  return $AgencyInfoCopyWith<$Res>(_self.agency, (value) {
    return _then(_self.copyWith(agency: value));
  });
}/// Create a copy of AppConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BrandingCopyWith<$Res> get branding {
  
  return $BrandingCopyWith<$Res>(_self.branding, (value) {
    return _then(_self.copyWith(branding: value));
  });
}/// Create a copy of AppConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ContactsCopyWith<$Res> get contacts {
  
  return $ContactsCopyWith<$Res>(_self.contacts, (value) {
    return _then(_self.copyWith(contacts: value));
  });
}
}


/// Adds pattern-matching-related methods to [AppConfig].
extension AppConfigPatterns on AppConfig {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppConfig() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppConfig value)  $default,){
final _that = this;
switch (_that) {
case _AppConfig():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppConfig value)?  $default,){
final _that = this;
switch (_that) {
case _AppConfig() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AgencyInfo agency, @BrandingConverter()  Branding branding,  Contacts contacts,  String currency, @FeaturesConverter()  Set<Feature> features)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppConfig() when $default != null:
return $default(_that.agency,_that.branding,_that.contacts,_that.currency,_that.features);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AgencyInfo agency, @BrandingConverter()  Branding branding,  Contacts contacts,  String currency, @FeaturesConverter()  Set<Feature> features)  $default,) {final _that = this;
switch (_that) {
case _AppConfig():
return $default(_that.agency,_that.branding,_that.contacts,_that.currency,_that.features);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AgencyInfo agency, @BrandingConverter()  Branding branding,  Contacts contacts,  String currency, @FeaturesConverter()  Set<Feature> features)?  $default,) {final _that = this;
switch (_that) {
case _AppConfig() when $default != null:
return $default(_that.agency,_that.branding,_that.contacts,_that.currency,_that.features);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AppConfig extends AppConfig {
  const _AppConfig({required this.agency, @BrandingConverter() required this.branding, required this.contacts, required this.currency, @FeaturesConverter() required  Set<Feature> features}): _features = features,super._();
  factory _AppConfig.fromJson(Map<String, dynamic> json) => _$AppConfigFromJson(json);

@override final  AgencyInfo agency;
@override@BrandingConverter() final  Branding branding;
@override final  Contacts contacts;
@override final  String currency;
 final  Set<Feature> _features;
@override@FeaturesConverter() Set<Feature> get features {
  if (_features is EqualUnmodifiableSetView) return _features;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_features);
}


/// Create a copy of AppConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppConfigCopyWith<_AppConfig> get copyWith => __$AppConfigCopyWithImpl<_AppConfig>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AppConfigToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppConfig&&(identical(other.agency, agency) || other.agency == agency)&&(identical(other.branding, branding) || other.branding == branding)&&(identical(other.contacts, contacts) || other.contacts == contacts)&&(identical(other.currency, currency) || other.currency == currency)&&const DeepCollectionEquality().equals(other.features, _features));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,agency,branding,contacts,currency,const DeepCollectionEquality().hash(_features));
}

@override
String toString() {
    return 'AppConfig(agency: $agency, branding: $branding, contacts: $contacts, currency: $currency, features: $features)';
}


}

/// @nodoc
abstract mixin class _$AppConfigCopyWith<$Res> implements $AppConfigCopyWith<$Res> {
  factory _$AppConfigCopyWith(_AppConfig value, $Res Function(_AppConfig) _then) = __$AppConfigCopyWithImpl;
@override @useResult
$Res call({
 AgencyInfo agency,@BrandingConverter() Branding branding, Contacts contacts, String currency,@FeaturesConverter() Set<Feature> features
});


@override $AgencyInfoCopyWith<$Res> get agency;@override $BrandingCopyWith<$Res> get branding;@override $ContactsCopyWith<$Res> get contacts;

}
/// @nodoc
class __$AppConfigCopyWithImpl<$Res>
    implements _$AppConfigCopyWith<$Res> {
  __$AppConfigCopyWithImpl(this._self, this._then);

  final _AppConfig _self;
  final $Res Function(_AppConfig) _then;

/// Create a copy of AppConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? agency = null,Object? branding = null,Object? contacts = null,Object? currency = null,Object? features = null,}) {
  return _then(_AppConfig(
agency: null == agency ? _self.agency : agency // ignore: cast_nullable_to_non_nullable
as AgencyInfo,branding: null == branding ? _self.branding : branding // ignore: cast_nullable_to_non_nullable
as Branding,contacts: null == contacts ? _self.contacts : contacts // ignore: cast_nullable_to_non_nullable
as Contacts,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,features: null == features ? _self._features : features // ignore: cast_nullable_to_non_nullable
as Set<Feature>,
  ));
}

/// Create a copy of AppConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AgencyInfoCopyWith<$Res> get agency {
  
  return $AgencyInfoCopyWith<$Res>(_self.agency, (value) {
    return _then(_self.copyWith(agency: value));
  });
}/// Create a copy of AppConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BrandingCopyWith<$Res> get branding {
  
  return $BrandingCopyWith<$Res>(_self.branding, (value) {
    return _then(_self.copyWith(branding: value));
  });
}/// Create a copy of AppConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ContactsCopyWith<$Res> get contacts {
  
  return $ContactsCopyWith<$Res>(_self.contacts, (value) {
    return _then(_self.copyWith(contacts: value));
  });
}
}

// dart format on
