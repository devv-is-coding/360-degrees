// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'listing_media.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ListingMedia {

 Uri get url;@JsonKey(unknownEnumValue: MediaType.unknown) MediaType get type; String? get description; bool get featured;
/// Create a copy of ListingMedia
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ListingMediaCopyWith<ListingMedia> get copyWith => _$ListingMediaCopyWithImpl<ListingMedia>(this as ListingMedia, _$identity);

  /// Serializes this ListingMedia to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ListingMedia;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ListingMedia&&(identical(other.url, _this.url) || other.url == _this.url)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.featured, _this.featured) || other.featured == _this.featured));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ListingMedia;
  return Object.hash(runtimeType,_this.url,_this.type,_this.description,_this.featured);
}

@override
String toString() {
  final _this = this as ListingMedia;
  return 'ListingMedia(url: ${_this.url}, type: ${_this.type}, description: ${_this.description}, featured: ${_this.featured})';
}


}

/// @nodoc
abstract mixin class $ListingMediaCopyWith<$Res>  {
  factory $ListingMediaCopyWith(ListingMedia value, $Res Function(ListingMedia) _then) = _$ListingMediaCopyWithImpl;
@useResult
$Res call({
 Uri url,@JsonKey(unknownEnumValue: MediaType.unknown) MediaType type, String? description, bool featured
});




}
/// @nodoc
class _$ListingMediaCopyWithImpl<$Res>
    implements $ListingMediaCopyWith<$Res> {
  _$ListingMediaCopyWithImpl(this._self, this._then);

  final ListingMedia _self;
  final $Res Function(ListingMedia) _then;

/// Create a copy of ListingMedia
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? url = null,Object? type = null,Object? description = freezed,Object? featured = null,}) {
  return _then(ListingMedia(
url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as Uri,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as MediaType,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,featured: null == featured ? _self.featured : featured // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ListingMedia].
extension ListingMediaPatterns on ListingMedia {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ListingMedia value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ListingMedia() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ListingMedia value)  $default,){
final _that = this;
switch (_that) {
case _ListingMedia():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ListingMedia value)?  $default,){
final _that = this;
switch (_that) {
case _ListingMedia() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Uri url, @JsonKey(unknownEnumValue: MediaType.unknown)  MediaType type,  String? description,  bool featured)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ListingMedia() when $default != null:
return $default(_that.url,_that.type,_that.description,_that.featured);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Uri url, @JsonKey(unknownEnumValue: MediaType.unknown)  MediaType type,  String? description,  bool featured)  $default,) {final _that = this;
switch (_that) {
case _ListingMedia():
return $default(_that.url,_that.type,_that.description,_that.featured);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Uri url, @JsonKey(unknownEnumValue: MediaType.unknown)  MediaType type,  String? description,  bool featured)?  $default,) {final _that = this;
switch (_that) {
case _ListingMedia() when $default != null:
return $default(_that.url,_that.type,_that.description,_that.featured);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ListingMedia implements ListingMedia {
  const _ListingMedia({required this.url, @JsonKey(unknownEnumValue: MediaType.unknown) required this.type, required this.description, required this.featured});
  factory _ListingMedia.fromJson(Map<String, dynamic> json) => _$ListingMediaFromJson(json);

@override final  Uri url;
@override@JsonKey(unknownEnumValue: MediaType.unknown) final  MediaType type;
@override final  String? description;
@override final  bool featured;

/// Create a copy of ListingMedia
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ListingMediaCopyWith<_ListingMedia> get copyWith => __$ListingMediaCopyWithImpl<_ListingMedia>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ListingMediaToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ListingMedia&&(identical(other.url, url) || other.url == url)&&(identical(other.type, type) || other.type == type)&&(identical(other.description, description) || other.description == description)&&(identical(other.featured, featured) || other.featured == featured));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,url,type,description,featured);
}

@override
String toString() {
    return 'ListingMedia(url: $url, type: $type, description: $description, featured: $featured)';
}


}

/// @nodoc
abstract mixin class _$ListingMediaCopyWith<$Res> implements $ListingMediaCopyWith<$Res> {
  factory _$ListingMediaCopyWith(_ListingMedia value, $Res Function(_ListingMedia) _then) = __$ListingMediaCopyWithImpl;
@override @useResult
$Res call({
 Uri url,@JsonKey(unknownEnumValue: MediaType.unknown) MediaType type, String? description, bool featured
});




}
/// @nodoc
class __$ListingMediaCopyWithImpl<$Res>
    implements _$ListingMediaCopyWith<$Res> {
  __$ListingMediaCopyWithImpl(this._self, this._then);

  final _ListingMedia _self;
  final $Res Function(_ListingMedia) _then;

/// Create a copy of ListingMedia
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? url = null,Object? type = null,Object? description = freezed,Object? featured = null,}) {
  return _then(_ListingMedia(
url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as Uri,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as MediaType,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,featured: null == featured ? _self.featured : featured // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
