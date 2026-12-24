// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'listing_query.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ListingQuery {

 ListingType? get type; ListingSort get sort; int? get minPrice; int? get maxPrice; String? get search; String? get locality; CalendarDate? get departsFrom; CalendarDate? get departsTo;
/// Create a copy of ListingQuery
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ListingQueryCopyWith<ListingQuery> get copyWith => _$ListingQueryCopyWithImpl<ListingQuery>(this as ListingQuery, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ListingQuery;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ListingQuery&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.sort, _this.sort) || other.sort == _this.sort)&&(identical(other.minPrice, _this.minPrice) || other.minPrice == _this.minPrice)&&(identical(other.maxPrice, _this.maxPrice) || other.maxPrice == _this.maxPrice)&&(identical(other.search, _this.search) || other.search == _this.search)&&(identical(other.locality, _this.locality) || other.locality == _this.locality)&&(identical(other.departsFrom, _this.departsFrom) || other.departsFrom == _this.departsFrom)&&(identical(other.departsTo, _this.departsTo) || other.departsTo == _this.departsTo));
}


@override
int get hashCode {
  final _this = this as ListingQuery;
  return Object.hash(runtimeType,_this.type,_this.sort,_this.minPrice,_this.maxPrice,_this.search,_this.locality,_this.departsFrom,_this.departsTo);
}

@override
String toString() {
  final _this = this as ListingQuery;
  return 'ListingQuery(type: ${_this.type}, sort: ${_this.sort}, minPrice: ${_this.minPrice}, maxPrice: ${_this.maxPrice}, search: ${_this.search}, locality: ${_this.locality}, departsFrom: ${_this.departsFrom}, departsTo: ${_this.departsTo})';
}


}

/// @nodoc
abstract mixin class $ListingQueryCopyWith<$Res>  {
  factory $ListingQueryCopyWith(ListingQuery value, $Res Function(ListingQuery) _then) = _$ListingQueryCopyWithImpl;
@useResult
$Res call({
 ListingType? type, ListingSort sort, int? minPrice, int? maxPrice, String? search, String? locality, CalendarDate? departsFrom, CalendarDate? departsTo
});




}
/// @nodoc
class _$ListingQueryCopyWithImpl<$Res>
    implements $ListingQueryCopyWith<$Res> {
  _$ListingQueryCopyWithImpl(this._self, this._then);

  final ListingQuery _self;
  final $Res Function(ListingQuery) _then;

/// Create a copy of ListingQuery
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = freezed,Object? sort = null,Object? minPrice = freezed,Object? maxPrice = freezed,Object? search = freezed,Object? locality = freezed,Object? departsFrom = freezed,Object? departsTo = freezed,}) {
  return _then(ListingQuery(
type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as ListingType?,sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as ListingSort,minPrice: freezed == minPrice ? _self.minPrice : minPrice // ignore: cast_nullable_to_non_nullable
as int?,maxPrice: freezed == maxPrice ? _self.maxPrice : maxPrice // ignore: cast_nullable_to_non_nullable
as int?,search: freezed == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String?,locality: freezed == locality ? _self.locality : locality // ignore: cast_nullable_to_non_nullable
as String?,departsFrom: freezed == departsFrom ? _self.departsFrom : departsFrom // ignore: cast_nullable_to_non_nullable
as CalendarDate?,departsTo: freezed == departsTo ? _self.departsTo : departsTo // ignore: cast_nullable_to_non_nullable
as CalendarDate?,
  ));
}

}


/// Adds pattern-matching-related methods to [ListingQuery].
extension ListingQueryPatterns on ListingQuery {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ListingQuery value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ListingQuery() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ListingQuery value)  $default,){
final _that = this;
switch (_that) {
case _ListingQuery():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ListingQuery value)?  $default,){
final _that = this;
switch (_that) {
case _ListingQuery() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ListingType? type,  ListingSort sort,  int? minPrice,  int? maxPrice,  String? search,  String? locality,  CalendarDate? departsFrom,  CalendarDate? departsTo)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ListingQuery() when $default != null:
return $default(_that.type,_that.sort,_that.minPrice,_that.maxPrice,_that.search,_that.locality,_that.departsFrom,_that.departsTo);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ListingType? type,  ListingSort sort,  int? minPrice,  int? maxPrice,  String? search,  String? locality,  CalendarDate? departsFrom,  CalendarDate? departsTo)  $default,) {final _that = this;
switch (_that) {
case _ListingQuery():
return $default(_that.type,_that.sort,_that.minPrice,_that.maxPrice,_that.search,_that.locality,_that.departsFrom,_that.departsTo);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ListingType? type,  ListingSort sort,  int? minPrice,  int? maxPrice,  String? search,  String? locality,  CalendarDate? departsFrom,  CalendarDate? departsTo)?  $default,) {final _that = this;
switch (_that) {
case _ListingQuery() when $default != null:
return $default(_that.type,_that.sort,_that.minPrice,_that.maxPrice,_that.search,_that.locality,_that.departsFrom,_that.departsTo);case _:
  return null;

}
}

}

/// @nodoc


class _ListingQuery extends ListingQuery {
  const _ListingQuery({this.type, this.sort = ListingSort.newest, this.minPrice, this.maxPrice, this.search, this.locality, this.departsFrom, this.departsTo}): super._();
  

@override final  ListingType? type;
@override@JsonKey() final  ListingSort sort;
@override final  int? minPrice;
@override final  int? maxPrice;
@override final  String? search;
@override final  String? locality;
@override final  CalendarDate? departsFrom;
@override final  CalendarDate? departsTo;

/// Create a copy of ListingQuery
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ListingQueryCopyWith<_ListingQuery> get copyWith => __$ListingQueryCopyWithImpl<_ListingQuery>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ListingQuery&&(identical(other.type, type) || other.type == type)&&(identical(other.sort, sort) || other.sort == sort)&&(identical(other.minPrice, minPrice) || other.minPrice == minPrice)&&(identical(other.maxPrice, maxPrice) || other.maxPrice == maxPrice)&&(identical(other.search, search) || other.search == search)&&(identical(other.locality, locality) || other.locality == locality)&&(identical(other.departsFrom, departsFrom) || other.departsFrom == departsFrom)&&(identical(other.departsTo, departsTo) || other.departsTo == departsTo));
}


@override
int get hashCode {
    return Object.hash(runtimeType,type,sort,minPrice,maxPrice,search,locality,departsFrom,departsTo);
}

@override
String toString() {
    return 'ListingQuery(type: $type, sort: $sort, minPrice: $minPrice, maxPrice: $maxPrice, search: $search, locality: $locality, departsFrom: $departsFrom, departsTo: $departsTo)';
}


}

/// @nodoc
abstract mixin class _$ListingQueryCopyWith<$Res> implements $ListingQueryCopyWith<$Res> {
  factory _$ListingQueryCopyWith(_ListingQuery value, $Res Function(_ListingQuery) _then) = __$ListingQueryCopyWithImpl;
@override @useResult
$Res call({
 ListingType? type, ListingSort sort, int? minPrice, int? maxPrice, String? search, String? locality, CalendarDate? departsFrom, CalendarDate? departsTo
});




}
/// @nodoc
class __$ListingQueryCopyWithImpl<$Res>
    implements _$ListingQueryCopyWith<$Res> {
  __$ListingQueryCopyWithImpl(this._self, this._then);

  final _ListingQuery _self;
  final $Res Function(_ListingQuery) _then;

/// Create a copy of ListingQuery
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = freezed,Object? sort = null,Object? minPrice = freezed,Object? maxPrice = freezed,Object? search = freezed,Object? locality = freezed,Object? departsFrom = freezed,Object? departsTo = freezed,}) {
  return _then(_ListingQuery(
type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as ListingType?,sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as ListingSort,minPrice: freezed == minPrice ? _self.minPrice : minPrice // ignore: cast_nullable_to_non_nullable
as int?,maxPrice: freezed == maxPrice ? _self.maxPrice : maxPrice // ignore: cast_nullable_to_non_nullable
as int?,search: freezed == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String?,locality: freezed == locality ? _self.locality : locality // ignore: cast_nullable_to_non_nullable
as String?,departsFrom: freezed == departsFrom ? _self.departsFrom : departsFrom // ignore: cast_nullable_to_non_nullable
as CalendarDate?,departsTo: freezed == departsTo ? _self.departsTo : departsTo // ignore: cast_nullable_to_non_nullable
as CalendarDate?,
  ));
}


}

// dart format on
