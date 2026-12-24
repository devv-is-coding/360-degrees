// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stop_check_in.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StopCheckIn {

 String get stop; String get booking;@UtcDateTimeConverter() DateTime get checkedInAt;
/// Create a copy of StopCheckIn
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StopCheckInCopyWith<StopCheckIn> get copyWith => _$StopCheckInCopyWithImpl<StopCheckIn>(this as StopCheckIn, _$identity);

  /// Serializes this StopCheckIn to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StopCheckIn;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StopCheckIn&&(identical(other.stop, _this.stop) || other.stop == _this.stop)&&(identical(other.booking, _this.booking) || other.booking == _this.booking)&&(identical(other.checkedInAt, _this.checkedInAt) || other.checkedInAt == _this.checkedInAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StopCheckIn;
  return Object.hash(runtimeType,_this.stop,_this.booking,_this.checkedInAt);
}

@override
String toString() {
  final _this = this as StopCheckIn;
  return 'StopCheckIn(stop: ${_this.stop}, booking: ${_this.booking}, checkedInAt: ${_this.checkedInAt})';
}


}

/// @nodoc
abstract mixin class $StopCheckInCopyWith<$Res>  {
  factory $StopCheckInCopyWith(StopCheckIn value, $Res Function(StopCheckIn) _then) = _$StopCheckInCopyWithImpl;
@useResult
$Res call({
 String stop, String booking,@UtcDateTimeConverter() DateTime checkedInAt
});




}
/// @nodoc
class _$StopCheckInCopyWithImpl<$Res>
    implements $StopCheckInCopyWith<$Res> {
  _$StopCheckInCopyWithImpl(this._self, this._then);

  final StopCheckIn _self;
  final $Res Function(StopCheckIn) _then;

/// Create a copy of StopCheckIn
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? stop = null,Object? booking = null,Object? checkedInAt = null,}) {
  return _then(StopCheckIn(
stop: null == stop ? _self.stop : stop // ignore: cast_nullable_to_non_nullable
as String,booking: null == booking ? _self.booking : booking // ignore: cast_nullable_to_non_nullable
as String,checkedInAt: null == checkedInAt ? _self.checkedInAt : checkedInAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [StopCheckIn].
extension StopCheckInPatterns on StopCheckIn {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StopCheckIn value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StopCheckIn() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StopCheckIn value)  $default,){
final _that = this;
switch (_that) {
case _StopCheckIn():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StopCheckIn value)?  $default,){
final _that = this;
switch (_that) {
case _StopCheckIn() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String stop,  String booking, @UtcDateTimeConverter()  DateTime checkedInAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StopCheckIn() when $default != null:
return $default(_that.stop,_that.booking,_that.checkedInAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String stop,  String booking, @UtcDateTimeConverter()  DateTime checkedInAt)  $default,) {final _that = this;
switch (_that) {
case _StopCheckIn():
return $default(_that.stop,_that.booking,_that.checkedInAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String stop,  String booking, @UtcDateTimeConverter()  DateTime checkedInAt)?  $default,) {final _that = this;
switch (_that) {
case _StopCheckIn() when $default != null:
return $default(_that.stop,_that.booking,_that.checkedInAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StopCheckIn implements StopCheckIn {
  const _StopCheckIn({required this.stop, required this.booking, @UtcDateTimeConverter() required this.checkedInAt});
  factory _StopCheckIn.fromJson(Map<String, dynamic> json) => _$StopCheckInFromJson(json);

@override final  String stop;
@override final  String booking;
@override@UtcDateTimeConverter() final  DateTime checkedInAt;

/// Create a copy of StopCheckIn
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StopCheckInCopyWith<_StopCheckIn> get copyWith => __$StopCheckInCopyWithImpl<_StopCheckIn>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StopCheckInToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StopCheckIn&&(identical(other.stop, stop) || other.stop == stop)&&(identical(other.booking, booking) || other.booking == booking)&&(identical(other.checkedInAt, checkedInAt) || other.checkedInAt == checkedInAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,stop,booking,checkedInAt);
}

@override
String toString() {
    return 'StopCheckIn(stop: $stop, booking: $booking, checkedInAt: $checkedInAt)';
}


}

/// @nodoc
abstract mixin class _$StopCheckInCopyWith<$Res> implements $StopCheckInCopyWith<$Res> {
  factory _$StopCheckInCopyWith(_StopCheckIn value, $Res Function(_StopCheckIn) _then) = __$StopCheckInCopyWithImpl;
@override @useResult
$Res call({
 String stop, String booking,@UtcDateTimeConverter() DateTime checkedInAt
});




}
/// @nodoc
class __$StopCheckInCopyWithImpl<$Res>
    implements _$StopCheckInCopyWith<$Res> {
  __$StopCheckInCopyWithImpl(this._self, this._then);

  final _StopCheckIn _self;
  final $Res Function(_StopCheckIn) _then;

/// Create a copy of StopCheckIn
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? stop = null,Object? booking = null,Object? checkedInAt = null,}) {
  return _then(_StopCheckIn(
stop: null == stop ? _self.stop : stop // ignore: cast_nullable_to_non_nullable
as String,booking: null == booking ? _self.booking : booking // ignore: cast_nullable_to_non_nullable
as String,checkedInAt: null == checkedInAt ? _self.checkedInAt : checkedInAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
