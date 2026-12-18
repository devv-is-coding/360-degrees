// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'option_stock.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OptionStock {

 int get optionId;@JsonKey(unknownEnumValue: OptionAvailability.unknown) OptionAvailability get availability; int? get available; List<NightStock>? get nights;
/// Create a copy of OptionStock
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OptionStockCopyWith<OptionStock> get copyWith => _$OptionStockCopyWithImpl<OptionStock>(this as OptionStock, _$identity);

  /// Serializes this OptionStock to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OptionStock;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OptionStock&&(identical(other.optionId, _this.optionId) || other.optionId == _this.optionId)&&(identical(other.availability, _this.availability) || other.availability == _this.availability)&&(identical(other.available, _this.available) || other.available == _this.available)&&const DeepCollectionEquality().equals(other.nights, _this.nights));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OptionStock;
  return Object.hash(runtimeType,_this.optionId,_this.availability,_this.available,const DeepCollectionEquality().hash(_this.nights));
}

@override
String toString() {
  final _this = this as OptionStock;
  return 'OptionStock(optionId: ${_this.optionId}, availability: ${_this.availability}, available: ${_this.available}, nights: ${_this.nights})';
}


}

/// @nodoc
abstract mixin class $OptionStockCopyWith<$Res>  {
  factory $OptionStockCopyWith(OptionStock value, $Res Function(OptionStock) _then) = _$OptionStockCopyWithImpl;
@useResult
$Res call({
 int optionId,@JsonKey(unknownEnumValue: OptionAvailability.unknown) OptionAvailability availability, int? available, List<NightStock>? nights
});




}
/// @nodoc
class _$OptionStockCopyWithImpl<$Res>
    implements $OptionStockCopyWith<$Res> {
  _$OptionStockCopyWithImpl(this._self, this._then);

  final OptionStock _self;
  final $Res Function(OptionStock) _then;

/// Create a copy of OptionStock
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? optionId = null,Object? availability = null,Object? available = freezed,Object? nights = freezed,}) {
  return _then(OptionStock(
optionId: null == optionId ? _self.optionId : optionId // ignore: cast_nullable_to_non_nullable
as int,availability: null == availability ? _self.availability : availability // ignore: cast_nullable_to_non_nullable
as OptionAvailability,available: freezed == available ? _self.available : available // ignore: cast_nullable_to_non_nullable
as int?,nights: freezed == nights ? _self.nights : nights // ignore: cast_nullable_to_non_nullable
as List<NightStock>?,
  ));
}

}


/// Adds pattern-matching-related methods to [OptionStock].
extension OptionStockPatterns on OptionStock {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OptionStock value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OptionStock() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OptionStock value)  $default,){
final _that = this;
switch (_that) {
case _OptionStock():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OptionStock value)?  $default,){
final _that = this;
switch (_that) {
case _OptionStock() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int optionId, @JsonKey(unknownEnumValue: OptionAvailability.unknown)  OptionAvailability availability,  int? available,  List<NightStock>? nights)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OptionStock() when $default != null:
return $default(_that.optionId,_that.availability,_that.available,_that.nights);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int optionId, @JsonKey(unknownEnumValue: OptionAvailability.unknown)  OptionAvailability availability,  int? available,  List<NightStock>? nights)  $default,) {final _that = this;
switch (_that) {
case _OptionStock():
return $default(_that.optionId,_that.availability,_that.available,_that.nights);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int optionId, @JsonKey(unknownEnumValue: OptionAvailability.unknown)  OptionAvailability availability,  int? available,  List<NightStock>? nights)?  $default,) {final _that = this;
switch (_that) {
case _OptionStock() when $default != null:
return $default(_that.optionId,_that.availability,_that.available,_that.nights);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OptionStock extends OptionStock {
  const _OptionStock({required this.optionId, @JsonKey(unknownEnumValue: OptionAvailability.unknown) required this.availability, required this.available, required  List<NightStock>? nights}): _nights = nights,super._();
  factory _OptionStock.fromJson(Map<String, dynamic> json) => _$OptionStockFromJson(json);

@override final  int optionId;
@override@JsonKey(unknownEnumValue: OptionAvailability.unknown) final  OptionAvailability availability;
@override final  int? available;
 final  List<NightStock>? _nights;
@override List<NightStock>? get nights {
  final value = _nights;
  if (value == null) return null;
  if (_nights is EqualUnmodifiableListView) return _nights;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of OptionStock
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OptionStockCopyWith<_OptionStock> get copyWith => __$OptionStockCopyWithImpl<_OptionStock>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OptionStockToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OptionStock&&(identical(other.optionId, optionId) || other.optionId == optionId)&&(identical(other.availability, availability) || other.availability == availability)&&(identical(other.available, available) || other.available == available)&&const DeepCollectionEquality().equals(other.nights, _nights));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,optionId,availability,available,const DeepCollectionEquality().hash(_nights));
}

@override
String toString() {
    return 'OptionStock(optionId: $optionId, availability: $availability, available: $available, nights: $nights)';
}


}

/// @nodoc
abstract mixin class _$OptionStockCopyWith<$Res> implements $OptionStockCopyWith<$Res> {
  factory _$OptionStockCopyWith(_OptionStock value, $Res Function(_OptionStock) _then) = __$OptionStockCopyWithImpl;
@override @useResult
$Res call({
 int optionId,@JsonKey(unknownEnumValue: OptionAvailability.unknown) OptionAvailability availability, int? available, List<NightStock>? nights
});




}
/// @nodoc
class __$OptionStockCopyWithImpl<$Res>
    implements _$OptionStockCopyWith<$Res> {
  __$OptionStockCopyWithImpl(this._self, this._then);

  final _OptionStock _self;
  final $Res Function(_OptionStock) _then;

/// Create a copy of OptionStock
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? optionId = null,Object? availability = null,Object? available = freezed,Object? nights = freezed,}) {
  return _then(_OptionStock(
optionId: null == optionId ? _self.optionId : optionId // ignore: cast_nullable_to_non_nullable
as int,availability: null == availability ? _self.availability : availability // ignore: cast_nullable_to_non_nullable
as OptionAvailability,available: freezed == available ? _self.available : available // ignore: cast_nullable_to_non_nullable
as int?,nights: freezed == nights ? _self._nights : nights // ignore: cast_nullable_to_non_nullable
as List<NightStock>?,
  ));
}


}

// dart format on
