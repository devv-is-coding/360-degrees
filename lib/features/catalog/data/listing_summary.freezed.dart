// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'listing_summary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ListingSummary {

 String get slug; String get name;@JsonKey(unknownEnumValue: ListingType.unknown) ListingType get type; String? get summary; Money? get fromPrice; Uri? get imageUrl; ListingRating get rating;@CalendarDateConverter() CalendarDate? get departsOn;@CalendarDateConverter() CalendarDate? get returnsOn;
/// Create a copy of ListingSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ListingSummaryCopyWith<ListingSummary> get copyWith => _$ListingSummaryCopyWithImpl<ListingSummary>(this as ListingSummary, _$identity);

  /// Serializes this ListingSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ListingSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ListingSummary&&(identical(other.slug, _this.slug) || other.slug == _this.slug)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.summary, _this.summary) || other.summary == _this.summary)&&(identical(other.fromPrice, _this.fromPrice) || other.fromPrice == _this.fromPrice)&&(identical(other.imageUrl, _this.imageUrl) || other.imageUrl == _this.imageUrl)&&(identical(other.rating, _this.rating) || other.rating == _this.rating)&&(identical(other.departsOn, _this.departsOn) || other.departsOn == _this.departsOn)&&(identical(other.returnsOn, _this.returnsOn) || other.returnsOn == _this.returnsOn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ListingSummary;
  return Object.hash(runtimeType,_this.slug,_this.name,_this.type,_this.summary,_this.fromPrice,_this.imageUrl,_this.rating,_this.departsOn,_this.returnsOn);
}

@override
String toString() {
  final _this = this as ListingSummary;
  return 'ListingSummary(slug: ${_this.slug}, name: ${_this.name}, type: ${_this.type}, summary: ${_this.summary}, fromPrice: ${_this.fromPrice}, imageUrl: ${_this.imageUrl}, rating: ${_this.rating}, departsOn: ${_this.departsOn}, returnsOn: ${_this.returnsOn})';
}


}

/// @nodoc
abstract mixin class $ListingSummaryCopyWith<$Res>  {
  factory $ListingSummaryCopyWith(ListingSummary value, $Res Function(ListingSummary) _then) = _$ListingSummaryCopyWithImpl;
@useResult
$Res call({
 String slug, String name,@JsonKey(unknownEnumValue: ListingType.unknown) ListingType type, String? summary, Money? fromPrice, Uri? imageUrl, ListingRating rating,@CalendarDateConverter() CalendarDate? departsOn,@CalendarDateConverter() CalendarDate? returnsOn
});


$MoneyCopyWith<$Res>? get fromPrice;$ListingRatingCopyWith<$Res> get rating;

}
/// @nodoc
class _$ListingSummaryCopyWithImpl<$Res>
    implements $ListingSummaryCopyWith<$Res> {
  _$ListingSummaryCopyWithImpl(this._self, this._then);

  final ListingSummary _self;
  final $Res Function(ListingSummary) _then;

/// Create a copy of ListingSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? slug = null,Object? name = null,Object? type = null,Object? summary = freezed,Object? fromPrice = freezed,Object? imageUrl = freezed,Object? rating = null,Object? departsOn = freezed,Object? returnsOn = freezed,}) {
  return _then(ListingSummary(
slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as ListingType,summary: freezed == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String?,fromPrice: freezed == fromPrice ? _self.fromPrice : fromPrice // ignore: cast_nullable_to_non_nullable
as Money?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as Uri?,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as ListingRating,departsOn: freezed == departsOn ? _self.departsOn : departsOn // ignore: cast_nullable_to_non_nullable
as CalendarDate?,returnsOn: freezed == returnsOn ? _self.returnsOn : returnsOn // ignore: cast_nullable_to_non_nullable
as CalendarDate?,
  ));
}
/// Create a copy of ListingSummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res>? get fromPrice {
    if (_self.fromPrice == null) {
    return null;
  }

  return $MoneyCopyWith<$Res>(_self.fromPrice!, (value) {
    return _then(_self.copyWith(fromPrice: value));
  });
}/// Create a copy of ListingSummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ListingRatingCopyWith<$Res> get rating {
  
  return $ListingRatingCopyWith<$Res>(_self.rating, (value) {
    return _then(_self.copyWith(rating: value));
  });
}
}


/// Adds pattern-matching-related methods to [ListingSummary].
extension ListingSummaryPatterns on ListingSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ListingSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ListingSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ListingSummary value)  $default,){
final _that = this;
switch (_that) {
case _ListingSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ListingSummary value)?  $default,){
final _that = this;
switch (_that) {
case _ListingSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String slug,  String name, @JsonKey(unknownEnumValue: ListingType.unknown)  ListingType type,  String? summary,  Money? fromPrice,  Uri? imageUrl,  ListingRating rating, @CalendarDateConverter()  CalendarDate? departsOn, @CalendarDateConverter()  CalendarDate? returnsOn)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ListingSummary() when $default != null:
return $default(_that.slug,_that.name,_that.type,_that.summary,_that.fromPrice,_that.imageUrl,_that.rating,_that.departsOn,_that.returnsOn);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String slug,  String name, @JsonKey(unknownEnumValue: ListingType.unknown)  ListingType type,  String? summary,  Money? fromPrice,  Uri? imageUrl,  ListingRating rating, @CalendarDateConverter()  CalendarDate? departsOn, @CalendarDateConverter()  CalendarDate? returnsOn)  $default,) {final _that = this;
switch (_that) {
case _ListingSummary():
return $default(_that.slug,_that.name,_that.type,_that.summary,_that.fromPrice,_that.imageUrl,_that.rating,_that.departsOn,_that.returnsOn);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String slug,  String name, @JsonKey(unknownEnumValue: ListingType.unknown)  ListingType type,  String? summary,  Money? fromPrice,  Uri? imageUrl,  ListingRating rating, @CalendarDateConverter()  CalendarDate? departsOn, @CalendarDateConverter()  CalendarDate? returnsOn)?  $default,) {final _that = this;
switch (_that) {
case _ListingSummary() when $default != null:
return $default(_that.slug,_that.name,_that.type,_that.summary,_that.fromPrice,_that.imageUrl,_that.rating,_that.departsOn,_that.returnsOn);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ListingSummary implements ListingSummary {
  const _ListingSummary({required this.slug, required this.name, @JsonKey(unknownEnumValue: ListingType.unknown) required this.type, required this.summary, required this.fromPrice, required this.imageUrl, required this.rating, @CalendarDateConverter() required this.departsOn, @CalendarDateConverter() required this.returnsOn});
  factory _ListingSummary.fromJson(Map<String, dynamic> json) => _$ListingSummaryFromJson(json);

@override final  String slug;
@override final  String name;
@override@JsonKey(unknownEnumValue: ListingType.unknown) final  ListingType type;
@override final  String? summary;
@override final  Money? fromPrice;
@override final  Uri? imageUrl;
@override final  ListingRating rating;
@override@CalendarDateConverter() final  CalendarDate? departsOn;
@override@CalendarDateConverter() final  CalendarDate? returnsOn;

/// Create a copy of ListingSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ListingSummaryCopyWith<_ListingSummary> get copyWith => __$ListingSummaryCopyWithImpl<_ListingSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ListingSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ListingSummary&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.name, name) || other.name == name)&&(identical(other.type, type) || other.type == type)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.fromPrice, fromPrice) || other.fromPrice == fromPrice)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.departsOn, departsOn) || other.departsOn == departsOn)&&(identical(other.returnsOn, returnsOn) || other.returnsOn == returnsOn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,slug,name,type,summary,fromPrice,imageUrl,rating,departsOn,returnsOn);
}

@override
String toString() {
    return 'ListingSummary(slug: $slug, name: $name, type: $type, summary: $summary, fromPrice: $fromPrice, imageUrl: $imageUrl, rating: $rating, departsOn: $departsOn, returnsOn: $returnsOn)';
}


}

/// @nodoc
abstract mixin class _$ListingSummaryCopyWith<$Res> implements $ListingSummaryCopyWith<$Res> {
  factory _$ListingSummaryCopyWith(_ListingSummary value, $Res Function(_ListingSummary) _then) = __$ListingSummaryCopyWithImpl;
@override @useResult
$Res call({
 String slug, String name,@JsonKey(unknownEnumValue: ListingType.unknown) ListingType type, String? summary, Money? fromPrice, Uri? imageUrl, ListingRating rating,@CalendarDateConverter() CalendarDate? departsOn,@CalendarDateConverter() CalendarDate? returnsOn
});


@override $MoneyCopyWith<$Res>? get fromPrice;@override $ListingRatingCopyWith<$Res> get rating;

}
/// @nodoc
class __$ListingSummaryCopyWithImpl<$Res>
    implements _$ListingSummaryCopyWith<$Res> {
  __$ListingSummaryCopyWithImpl(this._self, this._then);

  final _ListingSummary _self;
  final $Res Function(_ListingSummary) _then;

/// Create a copy of ListingSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? slug = null,Object? name = null,Object? type = null,Object? summary = freezed,Object? fromPrice = freezed,Object? imageUrl = freezed,Object? rating = null,Object? departsOn = freezed,Object? returnsOn = freezed,}) {
  return _then(_ListingSummary(
slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as ListingType,summary: freezed == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String?,fromPrice: freezed == fromPrice ? _self.fromPrice : fromPrice // ignore: cast_nullable_to_non_nullable
as Money?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as Uri?,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as ListingRating,departsOn: freezed == departsOn ? _self.departsOn : departsOn // ignore: cast_nullable_to_non_nullable
as CalendarDate?,returnsOn: freezed == returnsOn ? _self.returnsOn : returnsOn // ignore: cast_nullable_to_non_nullable
as CalendarDate?,
  ));
}

/// Create a copy of ListingSummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res>? get fromPrice {
    if (_self.fromPrice == null) {
    return null;
  }

  return $MoneyCopyWith<$Res>(_self.fromPrice!, (value) {
    return _then(_self.copyWith(fromPrice: value));
  });
}/// Create a copy of ListingSummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ListingRatingCopyWith<$Res> get rating {
  
  return $ListingRatingCopyWith<$Res>(_self.rating, (value) {
    return _then(_self.copyWith(rating: value));
  });
}
}

// dart format on
