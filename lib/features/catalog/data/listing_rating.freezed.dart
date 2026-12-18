// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'listing_rating.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ListingRating {

 double? get average; int get count;
/// Create a copy of ListingRating
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ListingRatingCopyWith<ListingRating> get copyWith => _$ListingRatingCopyWithImpl<ListingRating>(this as ListingRating, _$identity);

  /// Serializes this ListingRating to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ListingRating;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ListingRating&&(identical(other.average, _this.average) || other.average == _this.average)&&(identical(other.count, _this.count) || other.count == _this.count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ListingRating;
  return Object.hash(runtimeType,_this.average,_this.count);
}

@override
String toString() {
  final _this = this as ListingRating;
  return 'ListingRating(average: ${_this.average}, count: ${_this.count})';
}


}

/// @nodoc
abstract mixin class $ListingRatingCopyWith<$Res>  {
  factory $ListingRatingCopyWith(ListingRating value, $Res Function(ListingRating) _then) = _$ListingRatingCopyWithImpl;
@useResult
$Res call({
 double? average, int count
});




}
/// @nodoc
class _$ListingRatingCopyWithImpl<$Res>
    implements $ListingRatingCopyWith<$Res> {
  _$ListingRatingCopyWithImpl(this._self, this._then);

  final ListingRating _self;
  final $Res Function(ListingRating) _then;

/// Create a copy of ListingRating
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? average = freezed,Object? count = null,}) {
  return _then(ListingRating(
average: freezed == average ? _self.average : average // ignore: cast_nullable_to_non_nullable
as double?,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ListingRating].
extension ListingRatingPatterns on ListingRating {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ListingRating value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ListingRating() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ListingRating value)  $default,){
final _that = this;
switch (_that) {
case _ListingRating():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ListingRating value)?  $default,){
final _that = this;
switch (_that) {
case _ListingRating() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double? average,  int count)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ListingRating() when $default != null:
return $default(_that.average,_that.count);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double? average,  int count)  $default,) {final _that = this;
switch (_that) {
case _ListingRating():
return $default(_that.average,_that.count);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double? average,  int count)?  $default,) {final _that = this;
switch (_that) {
case _ListingRating() when $default != null:
return $default(_that.average,_that.count);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ListingRating implements ListingRating {
  const _ListingRating({required this.average, required this.count});
  factory _ListingRating.fromJson(Map<String, dynamic> json) => _$ListingRatingFromJson(json);

@override final  double? average;
@override final  int count;

/// Create a copy of ListingRating
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ListingRatingCopyWith<_ListingRating> get copyWith => __$ListingRatingCopyWithImpl<_ListingRating>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ListingRatingToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ListingRating&&(identical(other.average, average) || other.average == average)&&(identical(other.count, count) || other.count == count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,average,count);
}

@override
String toString() {
    return 'ListingRating(average: $average, count: $count)';
}


}

/// @nodoc
abstract mixin class _$ListingRatingCopyWith<$Res> implements $ListingRatingCopyWith<$Res> {
  factory _$ListingRatingCopyWith(_ListingRating value, $Res Function(_ListingRating) _then) = __$ListingRatingCopyWithImpl;
@override @useResult
$Res call({
 double? average, int count
});




}
/// @nodoc
class __$ListingRatingCopyWithImpl<$Res>
    implements _$ListingRatingCopyWith<$Res> {
  __$ListingRatingCopyWithImpl(this._self, this._then);

  final _ListingRating _self;
  final $Res Function(_ListingRating) _then;

/// Create a copy of ListingRating
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? average = freezed,Object? count = null,}) {
  return _then(_ListingRating(
average: freezed == average ? _self.average : average // ignore: cast_nullable_to_non_nullable
as double?,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
