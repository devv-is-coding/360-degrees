// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'booking_code.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BookingCode {

 String get code;@UtcDateTimeConverter() DateTime get expiresAt;
/// Create a copy of BookingCode
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingCodeCopyWith<BookingCode> get copyWith => _$BookingCodeCopyWithImpl<BookingCode>(this as BookingCode, _$identity);

  /// Serializes this BookingCode to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BookingCode;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingCode&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.expiresAt, _this.expiresAt) || other.expiresAt == _this.expiresAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BookingCode;
  return Object.hash(runtimeType,_this.code,_this.expiresAt);
}

@override
String toString() {
  final _this = this as BookingCode;
  return 'BookingCode(code: ${_this.code}, expiresAt: ${_this.expiresAt})';
}


}

/// @nodoc
abstract mixin class $BookingCodeCopyWith<$Res>  {
  factory $BookingCodeCopyWith(BookingCode value, $Res Function(BookingCode) _then) = _$BookingCodeCopyWithImpl;
@useResult
$Res call({
 String code,@UtcDateTimeConverter() DateTime expiresAt
});




}
/// @nodoc
class _$BookingCodeCopyWithImpl<$Res>
    implements $BookingCodeCopyWith<$Res> {
  _$BookingCodeCopyWithImpl(this._self, this._then);

  final BookingCode _self;
  final $Res Function(BookingCode) _then;

/// Create a copy of BookingCode
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = null,Object? expiresAt = null,}) {
  return _then(BookingCode(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [BookingCode].
extension BookingCodePatterns on BookingCode {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookingCode value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookingCode() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookingCode value)  $default,){
final _that = this;
switch (_that) {
case _BookingCode():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookingCode value)?  $default,){
final _that = this;
switch (_that) {
case _BookingCode() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String code, @UtcDateTimeConverter()  DateTime expiresAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookingCode() when $default != null:
return $default(_that.code,_that.expiresAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String code, @UtcDateTimeConverter()  DateTime expiresAt)  $default,) {final _that = this;
switch (_that) {
case _BookingCode():
return $default(_that.code,_that.expiresAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String code, @UtcDateTimeConverter()  DateTime expiresAt)?  $default,) {final _that = this;
switch (_that) {
case _BookingCode() when $default != null:
return $default(_that.code,_that.expiresAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BookingCode implements BookingCode {
  const _BookingCode({required this.code, @UtcDateTimeConverter() required this.expiresAt});
  factory _BookingCode.fromJson(Map<String, dynamic> json) => _$BookingCodeFromJson(json);

@override final  String code;
@override@UtcDateTimeConverter() final  DateTime expiresAt;

/// Create a copy of BookingCode
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingCodeCopyWith<_BookingCode> get copyWith => __$BookingCodeCopyWithImpl<_BookingCode>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BookingCodeToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookingCode&&(identical(other.code, code) || other.code == code)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,code,expiresAt);
}

@override
String toString() {
    return 'BookingCode(code: $code, expiresAt: $expiresAt)';
}


}

/// @nodoc
abstract mixin class _$BookingCodeCopyWith<$Res> implements $BookingCodeCopyWith<$Res> {
  factory _$BookingCodeCopyWith(_BookingCode value, $Res Function(_BookingCode) _then) = __$BookingCodeCopyWithImpl;
@override @useResult
$Res call({
 String code,@UtcDateTimeConverter() DateTime expiresAt
});




}
/// @nodoc
class __$BookingCodeCopyWithImpl<$Res>
    implements _$BookingCodeCopyWith<$Res> {
  __$BookingCodeCopyWithImpl(this._self, this._then);

  final _BookingCode _self;
  final $Res Function(_BookingCode) _then;

/// Create a copy of BookingCode
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = null,Object? expiresAt = null,}) {
  return _then(_BookingCode(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
