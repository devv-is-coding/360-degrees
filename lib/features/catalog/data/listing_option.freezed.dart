// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'listing_option.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ListingOption {

 int get id; String get name; String? get description;@JsonKey(unknownEnumValue: OptionAvailability.unknown) OptionAvailability get availability; Money get price; int? get minNights; int? get maxNights;
/// Create a copy of ListingOption
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ListingOptionCopyWith<ListingOption> get copyWith => _$ListingOptionCopyWithImpl<ListingOption>(this as ListingOption, _$identity);

  /// Serializes this ListingOption to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ListingOption;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ListingOption&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.availability, _this.availability) || other.availability == _this.availability)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.minNights, _this.minNights) || other.minNights == _this.minNights)&&(identical(other.maxNights, _this.maxNights) || other.maxNights == _this.maxNights));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ListingOption;
  return Object.hash(runtimeType,_this.id,_this.name,_this.description,_this.availability,_this.price,_this.minNights,_this.maxNights);
}

@override
String toString() {
  final _this = this as ListingOption;
  return 'ListingOption(id: ${_this.id}, name: ${_this.name}, description: ${_this.description}, availability: ${_this.availability}, price: ${_this.price}, minNights: ${_this.minNights}, maxNights: ${_this.maxNights})';
}


}

/// @nodoc
abstract mixin class $ListingOptionCopyWith<$Res>  {
  factory $ListingOptionCopyWith(ListingOption value, $Res Function(ListingOption) _then) = _$ListingOptionCopyWithImpl;
@useResult
$Res call({
 int id, String name, String? description,@JsonKey(unknownEnumValue: OptionAvailability.unknown) OptionAvailability availability, Money price, int? minNights, int? maxNights
});


$MoneyCopyWith<$Res> get price;

}
/// @nodoc
class _$ListingOptionCopyWithImpl<$Res>
    implements $ListingOptionCopyWith<$Res> {
  _$ListingOptionCopyWithImpl(this._self, this._then);

  final ListingOption _self;
  final $Res Function(ListingOption) _then;

/// Create a copy of ListingOption
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? availability = null,Object? price = null,Object? minNights = freezed,Object? maxNights = freezed,}) {
  return _then(ListingOption(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,availability: null == availability ? _self.availability : availability // ignore: cast_nullable_to_non_nullable
as OptionAvailability,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as Money,minNights: freezed == minNights ? _self.minNights : minNights // ignore: cast_nullable_to_non_nullable
as int?,maxNights: freezed == maxNights ? _self.maxNights : maxNights // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of ListingOption
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get price {
  
  return $MoneyCopyWith<$Res>(_self.price, (value) {
    return _then(_self.copyWith(price: value));
  });
}
}


/// Adds pattern-matching-related methods to [ListingOption].
extension ListingOptionPatterns on ListingOption {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ListingOption value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ListingOption() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ListingOption value)  $default,){
final _that = this;
switch (_that) {
case _ListingOption():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ListingOption value)?  $default,){
final _that = this;
switch (_that) {
case _ListingOption() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String? description, @JsonKey(unknownEnumValue: OptionAvailability.unknown)  OptionAvailability availability,  Money price,  int? minNights,  int? maxNights)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ListingOption() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.availability,_that.price,_that.minNights,_that.maxNights);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String? description, @JsonKey(unknownEnumValue: OptionAvailability.unknown)  OptionAvailability availability,  Money price,  int? minNights,  int? maxNights)  $default,) {final _that = this;
switch (_that) {
case _ListingOption():
return $default(_that.id,_that.name,_that.description,_that.availability,_that.price,_that.minNights,_that.maxNights);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String? description, @JsonKey(unknownEnumValue: OptionAvailability.unknown)  OptionAvailability availability,  Money price,  int? minNights,  int? maxNights)?  $default,) {final _that = this;
switch (_that) {
case _ListingOption() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.availability,_that.price,_that.minNights,_that.maxNights);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ListingOption implements ListingOption {
  const _ListingOption({required this.id, required this.name, required this.description, @JsonKey(unknownEnumValue: OptionAvailability.unknown) required this.availability, required this.price, required this.minNights, required this.maxNights});
  factory _ListingOption.fromJson(Map<String, dynamic> json) => _$ListingOptionFromJson(json);

@override final  int id;
@override final  String name;
@override final  String? description;
@override@JsonKey(unknownEnumValue: OptionAvailability.unknown) final  OptionAvailability availability;
@override final  Money price;
@override final  int? minNights;
@override final  int? maxNights;

/// Create a copy of ListingOption
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ListingOptionCopyWith<_ListingOption> get copyWith => __$ListingOptionCopyWithImpl<_ListingOption>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ListingOptionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ListingOption&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.availability, availability) || other.availability == availability)&&(identical(other.price, price) || other.price == price)&&(identical(other.minNights, minNights) || other.minNights == minNights)&&(identical(other.maxNights, maxNights) || other.maxNights == maxNights));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,description,availability,price,minNights,maxNights);
}

@override
String toString() {
    return 'ListingOption(id: $id, name: $name, description: $description, availability: $availability, price: $price, minNights: $minNights, maxNights: $maxNights)';
}


}

/// @nodoc
abstract mixin class _$ListingOptionCopyWith<$Res> implements $ListingOptionCopyWith<$Res> {
  factory _$ListingOptionCopyWith(_ListingOption value, $Res Function(_ListingOption) _then) = __$ListingOptionCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String? description,@JsonKey(unknownEnumValue: OptionAvailability.unknown) OptionAvailability availability, Money price, int? minNights, int? maxNights
});


@override $MoneyCopyWith<$Res> get price;

}
/// @nodoc
class __$ListingOptionCopyWithImpl<$Res>
    implements _$ListingOptionCopyWith<$Res> {
  __$ListingOptionCopyWithImpl(this._self, this._then);

  final _ListingOption _self;
  final $Res Function(_ListingOption) _then;

/// Create a copy of ListingOption
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? availability = null,Object? price = null,Object? minNights = freezed,Object? maxNights = freezed,}) {
  return _then(_ListingOption(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,availability: null == availability ? _self.availability : availability // ignore: cast_nullable_to_non_nullable
as OptionAvailability,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as Money,minNights: freezed == minNights ? _self.minNights : minNights // ignore: cast_nullable_to_non_nullable
as int?,maxNights: freezed == maxNights ? _self.maxNights : maxNights // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of ListingOption
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get price {
  
  return $MoneyCopyWith<$Res>(_self.price, (value) {
    return _then(_self.copyWith(price: value));
  });
}
}

// dart format on
