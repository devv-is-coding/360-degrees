// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'night_stock.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NightStock {

@CalendarDateConverter() CalendarDate get date; int get available;
/// Create a copy of NightStock
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NightStockCopyWith<NightStock> get copyWith => _$NightStockCopyWithImpl<NightStock>(this as NightStock, _$identity);

  /// Serializes this NightStock to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NightStock;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NightStock&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.available, _this.available) || other.available == _this.available));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NightStock;
  return Object.hash(runtimeType,_this.date,_this.available);
}

@override
String toString() {
  final _this = this as NightStock;
  return 'NightStock(date: ${_this.date}, available: ${_this.available})';
}


}

/// @nodoc
abstract mixin class $NightStockCopyWith<$Res>  {
  factory $NightStockCopyWith(NightStock value, $Res Function(NightStock) _then) = _$NightStockCopyWithImpl;
@useResult
$Res call({
@CalendarDateConverter() CalendarDate date, int available
});




}
/// @nodoc
class _$NightStockCopyWithImpl<$Res>
    implements $NightStockCopyWith<$Res> {
  _$NightStockCopyWithImpl(this._self, this._then);

  final NightStock _self;
  final $Res Function(NightStock) _then;

/// Create a copy of NightStock
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? available = null,}) {
  return _then(NightStock(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as CalendarDate,available: null == available ? _self.available : available // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [NightStock].
extension NightStockPatterns on NightStock {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NightStock value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NightStock() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NightStock value)  $default,){
final _that = this;
switch (_that) {
case _NightStock():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NightStock value)?  $default,){
final _that = this;
switch (_that) {
case _NightStock() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@CalendarDateConverter()  CalendarDate date,  int available)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NightStock() when $default != null:
return $default(_that.date,_that.available);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@CalendarDateConverter()  CalendarDate date,  int available)  $default,) {final _that = this;
switch (_that) {
case _NightStock():
return $default(_that.date,_that.available);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@CalendarDateConverter()  CalendarDate date,  int available)?  $default,) {final _that = this;
switch (_that) {
case _NightStock() when $default != null:
return $default(_that.date,_that.available);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NightStock implements NightStock {
  const _NightStock({@CalendarDateConverter() required this.date, required this.available});
  factory _NightStock.fromJson(Map<String, dynamic> json) => _$NightStockFromJson(json);

@override@CalendarDateConverter() final  CalendarDate date;
@override final  int available;

/// Create a copy of NightStock
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NightStockCopyWith<_NightStock> get copyWith => __$NightStockCopyWithImpl<_NightStock>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NightStockToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NightStock&&(identical(other.date, date) || other.date == date)&&(identical(other.available, available) || other.available == available));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,date,available);
}

@override
String toString() {
    return 'NightStock(date: $date, available: $available)';
}


}

/// @nodoc
abstract mixin class _$NightStockCopyWith<$Res> implements $NightStockCopyWith<$Res> {
  factory _$NightStockCopyWith(_NightStock value, $Res Function(_NightStock) _then) = __$NightStockCopyWithImpl;
@override @useResult
$Res call({
@CalendarDateConverter() CalendarDate date, int available
});




}
/// @nodoc
class __$NightStockCopyWithImpl<$Res>
    implements _$NightStockCopyWith<$Res> {
  __$NightStockCopyWithImpl(this._self, this._then);

  final _NightStock _self;
  final $Res Function(_NightStock) _then;

/// Create a copy of NightStock
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? available = null,}) {
  return _then(_NightStock(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as CalendarDate,available: null == available ? _self.available : available // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
