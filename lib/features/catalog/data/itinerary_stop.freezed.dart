// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'itinerary_stop.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ItineraryStop {

 int get sequence; String get location; String? get countryCode;@CalendarDateConverter() CalendarDate? get startsOn;@CalendarDateConverter() CalendarDate? get endsOn;
/// Create a copy of ItineraryStop
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ItineraryStopCopyWith<ItineraryStop> get copyWith => _$ItineraryStopCopyWithImpl<ItineraryStop>(this as ItineraryStop, _$identity);

  /// Serializes this ItineraryStop to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ItineraryStop;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ItineraryStop&&(identical(other.sequence, _this.sequence) || other.sequence == _this.sequence)&&(identical(other.location, _this.location) || other.location == _this.location)&&(identical(other.countryCode, _this.countryCode) || other.countryCode == _this.countryCode)&&(identical(other.startsOn, _this.startsOn) || other.startsOn == _this.startsOn)&&(identical(other.endsOn, _this.endsOn) || other.endsOn == _this.endsOn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ItineraryStop;
  return Object.hash(runtimeType,_this.sequence,_this.location,_this.countryCode,_this.startsOn,_this.endsOn);
}

@override
String toString() {
  final _this = this as ItineraryStop;
  return 'ItineraryStop(sequence: ${_this.sequence}, location: ${_this.location}, countryCode: ${_this.countryCode}, startsOn: ${_this.startsOn}, endsOn: ${_this.endsOn})';
}


}

/// @nodoc
abstract mixin class $ItineraryStopCopyWith<$Res>  {
  factory $ItineraryStopCopyWith(ItineraryStop value, $Res Function(ItineraryStop) _then) = _$ItineraryStopCopyWithImpl;
@useResult
$Res call({
 int sequence, String location, String? countryCode,@CalendarDateConverter() CalendarDate? startsOn,@CalendarDateConverter() CalendarDate? endsOn
});




}
/// @nodoc
class _$ItineraryStopCopyWithImpl<$Res>
    implements $ItineraryStopCopyWith<$Res> {
  _$ItineraryStopCopyWithImpl(this._self, this._then);

  final ItineraryStop _self;
  final $Res Function(ItineraryStop) _then;

/// Create a copy of ItineraryStop
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sequence = null,Object? location = null,Object? countryCode = freezed,Object? startsOn = freezed,Object? endsOn = freezed,}) {
  return _then(ItineraryStop(
sequence: null == sequence ? _self.sequence : sequence // ignore: cast_nullable_to_non_nullable
as int,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,countryCode: freezed == countryCode ? _self.countryCode : countryCode // ignore: cast_nullable_to_non_nullable
as String?,startsOn: freezed == startsOn ? _self.startsOn : startsOn // ignore: cast_nullable_to_non_nullable
as CalendarDate?,endsOn: freezed == endsOn ? _self.endsOn : endsOn // ignore: cast_nullable_to_non_nullable
as CalendarDate?,
  ));
}

}


/// Adds pattern-matching-related methods to [ItineraryStop].
extension ItineraryStopPatterns on ItineraryStop {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ItineraryStop value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ItineraryStop() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ItineraryStop value)  $default,){
final _that = this;
switch (_that) {
case _ItineraryStop():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ItineraryStop value)?  $default,){
final _that = this;
switch (_that) {
case _ItineraryStop() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int sequence,  String location,  String? countryCode, @CalendarDateConverter()  CalendarDate? startsOn, @CalendarDateConverter()  CalendarDate? endsOn)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ItineraryStop() when $default != null:
return $default(_that.sequence,_that.location,_that.countryCode,_that.startsOn,_that.endsOn);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int sequence,  String location,  String? countryCode, @CalendarDateConverter()  CalendarDate? startsOn, @CalendarDateConverter()  CalendarDate? endsOn)  $default,) {final _that = this;
switch (_that) {
case _ItineraryStop():
return $default(_that.sequence,_that.location,_that.countryCode,_that.startsOn,_that.endsOn);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int sequence,  String location,  String? countryCode, @CalendarDateConverter()  CalendarDate? startsOn, @CalendarDateConverter()  CalendarDate? endsOn)?  $default,) {final _that = this;
switch (_that) {
case _ItineraryStop() when $default != null:
return $default(_that.sequence,_that.location,_that.countryCode,_that.startsOn,_that.endsOn);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ItineraryStop implements ItineraryStop {
  const _ItineraryStop({required this.sequence, required this.location, required this.countryCode, @CalendarDateConverter() required this.startsOn, @CalendarDateConverter() required this.endsOn});
  factory _ItineraryStop.fromJson(Map<String, dynamic> json) => _$ItineraryStopFromJson(json);

@override final  int sequence;
@override final  String location;
@override final  String? countryCode;
@override@CalendarDateConverter() final  CalendarDate? startsOn;
@override@CalendarDateConverter() final  CalendarDate? endsOn;

/// Create a copy of ItineraryStop
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ItineraryStopCopyWith<_ItineraryStop> get copyWith => __$ItineraryStopCopyWithImpl<_ItineraryStop>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ItineraryStopToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ItineraryStop&&(identical(other.sequence, sequence) || other.sequence == sequence)&&(identical(other.location, location) || other.location == location)&&(identical(other.countryCode, countryCode) || other.countryCode == countryCode)&&(identical(other.startsOn, startsOn) || other.startsOn == startsOn)&&(identical(other.endsOn, endsOn) || other.endsOn == endsOn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,sequence,location,countryCode,startsOn,endsOn);
}

@override
String toString() {
    return 'ItineraryStop(sequence: $sequence, location: $location, countryCode: $countryCode, startsOn: $startsOn, endsOn: $endsOn)';
}


}

/// @nodoc
abstract mixin class _$ItineraryStopCopyWith<$Res> implements $ItineraryStopCopyWith<$Res> {
  factory _$ItineraryStopCopyWith(_ItineraryStop value, $Res Function(_ItineraryStop) _then) = __$ItineraryStopCopyWithImpl;
@override @useResult
$Res call({
 int sequence, String location, String? countryCode,@CalendarDateConverter() CalendarDate? startsOn,@CalendarDateConverter() CalendarDate? endsOn
});




}
/// @nodoc
class __$ItineraryStopCopyWithImpl<$Res>
    implements _$ItineraryStopCopyWith<$Res> {
  __$ItineraryStopCopyWithImpl(this._self, this._then);

  final _ItineraryStop _self;
  final $Res Function(_ItineraryStop) _then;

/// Create a copy of ItineraryStop
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sequence = null,Object? location = null,Object? countryCode = freezed,Object? startsOn = freezed,Object? endsOn = freezed,}) {
  return _then(_ItineraryStop(
sequence: null == sequence ? _self.sequence : sequence // ignore: cast_nullable_to_non_nullable
as int,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,countryCode: freezed == countryCode ? _self.countryCode : countryCode // ignore: cast_nullable_to_non_nullable
as String?,startsOn: freezed == startsOn ? _self.startsOn : startsOn // ignore: cast_nullable_to_non_nullable
as CalendarDate?,endsOn: freezed == endsOn ? _self.endsOn : endsOn // ignore: cast_nullable_to_non_nullable
as CalendarDate?,
  ));
}


}

// dart format on
