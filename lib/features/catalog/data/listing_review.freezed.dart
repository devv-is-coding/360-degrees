// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'listing_review.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ListingReview {

@JsonKey(name: 'customer_name') String get customerName; int get rating; String? get title; String? get content;@JsonKey(name: 'created_at') DateTime? get createdAt;
/// Create a copy of ListingReview
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ListingReviewCopyWith<ListingReview> get copyWith => _$ListingReviewCopyWithImpl<ListingReview>(this as ListingReview, _$identity);

  /// Serializes this ListingReview to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ListingReview;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ListingReview&&(identical(other.customerName, _this.customerName) || other.customerName == _this.customerName)&&(identical(other.rating, _this.rating) || other.rating == _this.rating)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.content, _this.content) || other.content == _this.content)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ListingReview;
  return Object.hash(runtimeType,_this.customerName,_this.rating,_this.title,_this.content,_this.createdAt);
}

@override
String toString() {
  final _this = this as ListingReview;
  return 'ListingReview(customerName: ${_this.customerName}, rating: ${_this.rating}, title: ${_this.title}, content: ${_this.content}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $ListingReviewCopyWith<$Res>  {
  factory $ListingReviewCopyWith(ListingReview value, $Res Function(ListingReview) _then) = _$ListingReviewCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'customer_name') String customerName, int rating, String? title, String? content,@JsonKey(name: 'created_at') DateTime? createdAt
});




}
/// @nodoc
class _$ListingReviewCopyWithImpl<$Res>
    implements $ListingReviewCopyWith<$Res> {
  _$ListingReviewCopyWithImpl(this._self, this._then);

  final ListingReview _self;
  final $Res Function(ListingReview) _then;

/// Create a copy of ListingReview
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? customerName = null,Object? rating = null,Object? title = freezed,Object? content = freezed,Object? createdAt = freezed,}) {
  return _then(ListingReview(
customerName: null == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as int,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,content: freezed == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [ListingReview].
extension ListingReviewPatterns on ListingReview {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ListingReview value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ListingReview() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ListingReview value)  $default,){
final _that = this;
switch (_that) {
case _ListingReview():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ListingReview value)?  $default,){
final _that = this;
switch (_that) {
case _ListingReview() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'customer_name')  String customerName,  int rating,  String? title,  String? content, @JsonKey(name: 'created_at')  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ListingReview() when $default != null:
return $default(_that.customerName,_that.rating,_that.title,_that.content,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'customer_name')  String customerName,  int rating,  String? title,  String? content, @JsonKey(name: 'created_at')  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _ListingReview():
return $default(_that.customerName,_that.rating,_that.title,_that.content,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'customer_name')  String customerName,  int rating,  String? title,  String? content, @JsonKey(name: 'created_at')  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _ListingReview() when $default != null:
return $default(_that.customerName,_that.rating,_that.title,_that.content,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ListingReview implements ListingReview {
  const _ListingReview({@JsonKey(name: 'customer_name') required this.customerName, required this.rating, required this.title, required this.content, @JsonKey(name: 'created_at') required this.createdAt});
  factory _ListingReview.fromJson(Map<String, dynamic> json) => _$ListingReviewFromJson(json);

@override@JsonKey(name: 'customer_name') final  String customerName;
@override final  int rating;
@override final  String? title;
@override final  String? content;
@override@JsonKey(name: 'created_at') final  DateTime? createdAt;

/// Create a copy of ListingReview
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ListingReviewCopyWith<_ListingReview> get copyWith => __$ListingReviewCopyWithImpl<_ListingReview>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ListingReviewToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ListingReview&&(identical(other.customerName, customerName) || other.customerName == customerName)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.title, title) || other.title == title)&&(identical(other.content, content) || other.content == content)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,customerName,rating,title,content,createdAt);
}

@override
String toString() {
    return 'ListingReview(customerName: $customerName, rating: $rating, title: $title, content: $content, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$ListingReviewCopyWith<$Res> implements $ListingReviewCopyWith<$Res> {
  factory _$ListingReviewCopyWith(_ListingReview value, $Res Function(_ListingReview) _then) = __$ListingReviewCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'customer_name') String customerName, int rating, String? title, String? content,@JsonKey(name: 'created_at') DateTime? createdAt
});




}
/// @nodoc
class __$ListingReviewCopyWithImpl<$Res>
    implements _$ListingReviewCopyWith<$Res> {
  __$ListingReviewCopyWithImpl(this._self, this._then);

  final _ListingReview _self;
  final $Res Function(_ListingReview) _then;

/// Create a copy of ListingReview
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? customerName = null,Object? rating = null,Object? title = freezed,Object? content = freezed,Object? createdAt = freezed,}) {
  return _then(_ListingReview(
customerName: null == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as int,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,content: freezed == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
