// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'agency_info.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AgencyInfo {

 String get name;@JsonKey(unknownEnumValue: AgencyStatus.unknown) AgencyStatus get status; bool get readOnly; String? get notice; int? get openedYear;
/// Create a copy of AgencyInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AgencyInfoCopyWith<AgencyInfo> get copyWith => _$AgencyInfoCopyWithImpl<AgencyInfo>(this as AgencyInfo, _$identity);

  /// Serializes this AgencyInfo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AgencyInfo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AgencyInfo&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.readOnly, _this.readOnly) || other.readOnly == _this.readOnly)&&(identical(other.notice, _this.notice) || other.notice == _this.notice)&&(identical(other.openedYear, _this.openedYear) || other.openedYear == _this.openedYear));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AgencyInfo;
  return Object.hash(runtimeType,_this.name,_this.status,_this.readOnly,_this.notice,_this.openedYear);
}

@override
String toString() {
  final _this = this as AgencyInfo;
  return 'AgencyInfo(name: ${_this.name}, status: ${_this.status}, readOnly: ${_this.readOnly}, notice: ${_this.notice}, openedYear: ${_this.openedYear})';
}


}

/// @nodoc
abstract mixin class $AgencyInfoCopyWith<$Res>  {
  factory $AgencyInfoCopyWith(AgencyInfo value, $Res Function(AgencyInfo) _then) = _$AgencyInfoCopyWithImpl;
@useResult
$Res call({
 String name,@JsonKey(unknownEnumValue: AgencyStatus.unknown) AgencyStatus status, bool readOnly, String? notice, int? openedYear
});




}
/// @nodoc
class _$AgencyInfoCopyWithImpl<$Res>
    implements $AgencyInfoCopyWith<$Res> {
  _$AgencyInfoCopyWithImpl(this._self, this._then);

  final AgencyInfo _self;
  final $Res Function(AgencyInfo) _then;

/// Create a copy of AgencyInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? status = null,Object? readOnly = null,Object? notice = freezed,Object? openedYear = freezed,}) {
  return _then(AgencyInfo(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AgencyStatus,readOnly: null == readOnly ? _self.readOnly : readOnly // ignore: cast_nullable_to_non_nullable
as bool,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as String?,openedYear: freezed == openedYear ? _self.openedYear : openedYear // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [AgencyInfo].
extension AgencyInfoPatterns on AgencyInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AgencyInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AgencyInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AgencyInfo value)  $default,){
final _that = this;
switch (_that) {
case _AgencyInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AgencyInfo value)?  $default,){
final _that = this;
switch (_that) {
case _AgencyInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name, @JsonKey(unknownEnumValue: AgencyStatus.unknown)  AgencyStatus status,  bool readOnly,  String? notice,  int? openedYear)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AgencyInfo() when $default != null:
return $default(_that.name,_that.status,_that.readOnly,_that.notice,_that.openedYear);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name, @JsonKey(unknownEnumValue: AgencyStatus.unknown)  AgencyStatus status,  bool readOnly,  String? notice,  int? openedYear)  $default,) {final _that = this;
switch (_that) {
case _AgencyInfo():
return $default(_that.name,_that.status,_that.readOnly,_that.notice,_that.openedYear);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name, @JsonKey(unknownEnumValue: AgencyStatus.unknown)  AgencyStatus status,  bool readOnly,  String? notice,  int? openedYear)?  $default,) {final _that = this;
switch (_that) {
case _AgencyInfo() when $default != null:
return $default(_that.name,_that.status,_that.readOnly,_that.notice,_that.openedYear);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AgencyInfo implements AgencyInfo {
  const _AgencyInfo({required this.name, @JsonKey(unknownEnumValue: AgencyStatus.unknown) required this.status, required this.readOnly, required this.notice, this.openedYear});
  factory _AgencyInfo.fromJson(Map<String, dynamic> json) => _$AgencyInfoFromJson(json);

@override final  String name;
@override@JsonKey(unknownEnumValue: AgencyStatus.unknown) final  AgencyStatus status;
@override final  bool readOnly;
@override final  String? notice;
@override final  int? openedYear;

/// Create a copy of AgencyInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AgencyInfoCopyWith<_AgencyInfo> get copyWith => __$AgencyInfoCopyWithImpl<_AgencyInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AgencyInfoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AgencyInfo&&(identical(other.name, name) || other.name == name)&&(identical(other.status, status) || other.status == status)&&(identical(other.readOnly, readOnly) || other.readOnly == readOnly)&&(identical(other.notice, notice) || other.notice == notice)&&(identical(other.openedYear, openedYear) || other.openedYear == openedYear));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,status,readOnly,notice,openedYear);
}

@override
String toString() {
    return 'AgencyInfo(name: $name, status: $status, readOnly: $readOnly, notice: $notice, openedYear: $openedYear)';
}


}

/// @nodoc
abstract mixin class _$AgencyInfoCopyWith<$Res> implements $AgencyInfoCopyWith<$Res> {
  factory _$AgencyInfoCopyWith(_AgencyInfo value, $Res Function(_AgencyInfo) _then) = __$AgencyInfoCopyWithImpl;
@override @useResult
$Res call({
 String name,@JsonKey(unknownEnumValue: AgencyStatus.unknown) AgencyStatus status, bool readOnly, String? notice, int? openedYear
});




}
/// @nodoc
class __$AgencyInfoCopyWithImpl<$Res>
    implements _$AgencyInfoCopyWith<$Res> {
  __$AgencyInfoCopyWithImpl(this._self, this._then);

  final _AgencyInfo _self;
  final $Res Function(_AgencyInfo) _then;

/// Create a copy of AgencyInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? status = null,Object? readOnly = null,Object? notice = freezed,Object? openedYear = freezed,}) {
  return _then(_AgencyInfo(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AgencyStatus,readOnly: null == readOnly ? _self.readOnly : readOnly // ignore: cast_nullable_to_non_nullable
as bool,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as String?,openedYear: freezed == openedYear ? _self.openedYear : openedYear // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
