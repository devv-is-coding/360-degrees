// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'booking_line.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BookingLine {

 int? get optionId; String get listingName; String? get listingSlug; Uri? get imageUrl; String get optionName;@JsonKey(unknownEnumValue: ListingType.unknown) ListingType get type; int get quantity; int? get nights;@CalendarDateConverter() CalendarDate? get startsOn;@CalendarDateConverter() CalendarDate? get endsOn; int? get adults; int? get kids; Money get unitPrice; Money get lineTotal;
/// Create a copy of BookingLine
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingLineCopyWith<BookingLine> get copyWith => _$BookingLineCopyWithImpl<BookingLine>(this as BookingLine, _$identity);

  /// Serializes this BookingLine to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BookingLine;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingLine&&(identical(other.optionId, _this.optionId) || other.optionId == _this.optionId)&&(identical(other.listingName, _this.listingName) || other.listingName == _this.listingName)&&(identical(other.listingSlug, _this.listingSlug) || other.listingSlug == _this.listingSlug)&&(identical(other.imageUrl, _this.imageUrl) || other.imageUrl == _this.imageUrl)&&(identical(other.optionName, _this.optionName) || other.optionName == _this.optionName)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.nights, _this.nights) || other.nights == _this.nights)&&(identical(other.startsOn, _this.startsOn) || other.startsOn == _this.startsOn)&&(identical(other.endsOn, _this.endsOn) || other.endsOn == _this.endsOn)&&(identical(other.adults, _this.adults) || other.adults == _this.adults)&&(identical(other.kids, _this.kids) || other.kids == _this.kids)&&(identical(other.unitPrice, _this.unitPrice) || other.unitPrice == _this.unitPrice)&&(identical(other.lineTotal, _this.lineTotal) || other.lineTotal == _this.lineTotal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BookingLine;
  return Object.hash(runtimeType,_this.optionId,_this.listingName,_this.listingSlug,_this.imageUrl,_this.optionName,_this.type,_this.quantity,_this.nights,_this.startsOn,_this.endsOn,_this.adults,_this.kids,_this.unitPrice,_this.lineTotal);
}

@override
String toString() {
  final _this = this as BookingLine;
  return 'BookingLine(optionId: ${_this.optionId}, listingName: ${_this.listingName}, listingSlug: ${_this.listingSlug}, imageUrl: ${_this.imageUrl}, optionName: ${_this.optionName}, type: ${_this.type}, quantity: ${_this.quantity}, nights: ${_this.nights}, startsOn: ${_this.startsOn}, endsOn: ${_this.endsOn}, adults: ${_this.adults}, kids: ${_this.kids}, unitPrice: ${_this.unitPrice}, lineTotal: ${_this.lineTotal})';
}


}

/// @nodoc
abstract mixin class $BookingLineCopyWith<$Res>  {
  factory $BookingLineCopyWith(BookingLine value, $Res Function(BookingLine) _then) = _$BookingLineCopyWithImpl;
@useResult
$Res call({
 int? optionId, String listingName, String? listingSlug, Uri? imageUrl, String optionName,@JsonKey(unknownEnumValue: ListingType.unknown) ListingType type, int quantity, int? nights,@CalendarDateConverter() CalendarDate? startsOn,@CalendarDateConverter() CalendarDate? endsOn, int? adults, int? kids, Money unitPrice, Money lineTotal
});


$MoneyCopyWith<$Res> get unitPrice;$MoneyCopyWith<$Res> get lineTotal;

}
/// @nodoc
class _$BookingLineCopyWithImpl<$Res>
    implements $BookingLineCopyWith<$Res> {
  _$BookingLineCopyWithImpl(this._self, this._then);

  final BookingLine _self;
  final $Res Function(BookingLine) _then;

/// Create a copy of BookingLine
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? optionId = freezed,Object? listingName = null,Object? listingSlug = freezed,Object? imageUrl = freezed,Object? optionName = null,Object? type = null,Object? quantity = null,Object? nights = freezed,Object? startsOn = freezed,Object? endsOn = freezed,Object? adults = freezed,Object? kids = freezed,Object? unitPrice = null,Object? lineTotal = null,}) {
  return _then(BookingLine(
optionId: freezed == optionId ? _self.optionId : optionId // ignore: cast_nullable_to_non_nullable
as int?,listingName: null == listingName ? _self.listingName : listingName // ignore: cast_nullable_to_non_nullable
as String,listingSlug: freezed == listingSlug ? _self.listingSlug : listingSlug // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as Uri?,optionName: null == optionName ? _self.optionName : optionName // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as ListingType,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,nights: freezed == nights ? _self.nights : nights // ignore: cast_nullable_to_non_nullable
as int?,startsOn: freezed == startsOn ? _self.startsOn : startsOn // ignore: cast_nullable_to_non_nullable
as CalendarDate?,endsOn: freezed == endsOn ? _self.endsOn : endsOn // ignore: cast_nullable_to_non_nullable
as CalendarDate?,adults: freezed == adults ? _self.adults : adults // ignore: cast_nullable_to_non_nullable
as int?,kids: freezed == kids ? _self.kids : kids // ignore: cast_nullable_to_non_nullable
as int?,unitPrice: null == unitPrice ? _self.unitPrice : unitPrice // ignore: cast_nullable_to_non_nullable
as Money,lineTotal: null == lineTotal ? _self.lineTotal : lineTotal // ignore: cast_nullable_to_non_nullable
as Money,
  ));
}
/// Create a copy of BookingLine
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get unitPrice {
  
  return $MoneyCopyWith<$Res>(_self.unitPrice, (value) {
    return _then(_self.copyWith(unitPrice: value));
  });
}/// Create a copy of BookingLine
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get lineTotal {
  
  return $MoneyCopyWith<$Res>(_self.lineTotal, (value) {
    return _then(_self.copyWith(lineTotal: value));
  });
}
}


/// Adds pattern-matching-related methods to [BookingLine].
extension BookingLinePatterns on BookingLine {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookingLine value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookingLine() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookingLine value)  $default,){
final _that = this;
switch (_that) {
case _BookingLine():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookingLine value)?  $default,){
final _that = this;
switch (_that) {
case _BookingLine() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? optionId,  String listingName,  String? listingSlug,  Uri? imageUrl,  String optionName, @JsonKey(unknownEnumValue: ListingType.unknown)  ListingType type,  int quantity,  int? nights, @CalendarDateConverter()  CalendarDate? startsOn, @CalendarDateConverter()  CalendarDate? endsOn,  int? adults,  int? kids,  Money unitPrice,  Money lineTotal)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookingLine() when $default != null:
return $default(_that.optionId,_that.listingName,_that.listingSlug,_that.imageUrl,_that.optionName,_that.type,_that.quantity,_that.nights,_that.startsOn,_that.endsOn,_that.adults,_that.kids,_that.unitPrice,_that.lineTotal);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? optionId,  String listingName,  String? listingSlug,  Uri? imageUrl,  String optionName, @JsonKey(unknownEnumValue: ListingType.unknown)  ListingType type,  int quantity,  int? nights, @CalendarDateConverter()  CalendarDate? startsOn, @CalendarDateConverter()  CalendarDate? endsOn,  int? adults,  int? kids,  Money unitPrice,  Money lineTotal)  $default,) {final _that = this;
switch (_that) {
case _BookingLine():
return $default(_that.optionId,_that.listingName,_that.listingSlug,_that.imageUrl,_that.optionName,_that.type,_that.quantity,_that.nights,_that.startsOn,_that.endsOn,_that.adults,_that.kids,_that.unitPrice,_that.lineTotal);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? optionId,  String listingName,  String? listingSlug,  Uri? imageUrl,  String optionName, @JsonKey(unknownEnumValue: ListingType.unknown)  ListingType type,  int quantity,  int? nights, @CalendarDateConverter()  CalendarDate? startsOn, @CalendarDateConverter()  CalendarDate? endsOn,  int? adults,  int? kids,  Money unitPrice,  Money lineTotal)?  $default,) {final _that = this;
switch (_that) {
case _BookingLine() when $default != null:
return $default(_that.optionId,_that.listingName,_that.listingSlug,_that.imageUrl,_that.optionName,_that.type,_that.quantity,_that.nights,_that.startsOn,_that.endsOn,_that.adults,_that.kids,_that.unitPrice,_that.lineTotal);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BookingLine implements BookingLine {
  const _BookingLine({required this.optionId, required this.listingName, this.listingSlug, this.imageUrl, required this.optionName, @JsonKey(unknownEnumValue: ListingType.unknown) required this.type, required this.quantity, required this.nights, @CalendarDateConverter() required this.startsOn, @CalendarDateConverter() required this.endsOn, required this.adults, required this.kids, required this.unitPrice, required this.lineTotal});
  factory _BookingLine.fromJson(Map<String, dynamic> json) => _$BookingLineFromJson(json);

@override final  int? optionId;
@override final  String listingName;
@override final  String? listingSlug;
@override final  Uri? imageUrl;
@override final  String optionName;
@override@JsonKey(unknownEnumValue: ListingType.unknown) final  ListingType type;
@override final  int quantity;
@override final  int? nights;
@override@CalendarDateConverter() final  CalendarDate? startsOn;
@override@CalendarDateConverter() final  CalendarDate? endsOn;
@override final  int? adults;
@override final  int? kids;
@override final  Money unitPrice;
@override final  Money lineTotal;

/// Create a copy of BookingLine
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingLineCopyWith<_BookingLine> get copyWith => __$BookingLineCopyWithImpl<_BookingLine>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BookingLineToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookingLine&&(identical(other.optionId, optionId) || other.optionId == optionId)&&(identical(other.listingName, listingName) || other.listingName == listingName)&&(identical(other.listingSlug, listingSlug) || other.listingSlug == listingSlug)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.optionName, optionName) || other.optionName == optionName)&&(identical(other.type, type) || other.type == type)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.nights, nights) || other.nights == nights)&&(identical(other.startsOn, startsOn) || other.startsOn == startsOn)&&(identical(other.endsOn, endsOn) || other.endsOn == endsOn)&&(identical(other.adults, adults) || other.adults == adults)&&(identical(other.kids, kids) || other.kids == kids)&&(identical(other.unitPrice, unitPrice) || other.unitPrice == unitPrice)&&(identical(other.lineTotal, lineTotal) || other.lineTotal == lineTotal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,optionId,listingName,listingSlug,imageUrl,optionName,type,quantity,nights,startsOn,endsOn,adults,kids,unitPrice,lineTotal);
}

@override
String toString() {
    return 'BookingLine(optionId: $optionId, listingName: $listingName, listingSlug: $listingSlug, imageUrl: $imageUrl, optionName: $optionName, type: $type, quantity: $quantity, nights: $nights, startsOn: $startsOn, endsOn: $endsOn, adults: $adults, kids: $kids, unitPrice: $unitPrice, lineTotal: $lineTotal)';
}


}

/// @nodoc
abstract mixin class _$BookingLineCopyWith<$Res> implements $BookingLineCopyWith<$Res> {
  factory _$BookingLineCopyWith(_BookingLine value, $Res Function(_BookingLine) _then) = __$BookingLineCopyWithImpl;
@override @useResult
$Res call({
 int? optionId, String listingName, String? listingSlug, Uri? imageUrl, String optionName,@JsonKey(unknownEnumValue: ListingType.unknown) ListingType type, int quantity, int? nights,@CalendarDateConverter() CalendarDate? startsOn,@CalendarDateConverter() CalendarDate? endsOn, int? adults, int? kids, Money unitPrice, Money lineTotal
});


@override $MoneyCopyWith<$Res> get unitPrice;@override $MoneyCopyWith<$Res> get lineTotal;

}
/// @nodoc
class __$BookingLineCopyWithImpl<$Res>
    implements _$BookingLineCopyWith<$Res> {
  __$BookingLineCopyWithImpl(this._self, this._then);

  final _BookingLine _self;
  final $Res Function(_BookingLine) _then;

/// Create a copy of BookingLine
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? optionId = freezed,Object? listingName = null,Object? listingSlug = freezed,Object? imageUrl = freezed,Object? optionName = null,Object? type = null,Object? quantity = null,Object? nights = freezed,Object? startsOn = freezed,Object? endsOn = freezed,Object? adults = freezed,Object? kids = freezed,Object? unitPrice = null,Object? lineTotal = null,}) {
  return _then(_BookingLine(
optionId: freezed == optionId ? _self.optionId : optionId // ignore: cast_nullable_to_non_nullable
as int?,listingName: null == listingName ? _self.listingName : listingName // ignore: cast_nullable_to_non_nullable
as String,listingSlug: freezed == listingSlug ? _self.listingSlug : listingSlug // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as Uri?,optionName: null == optionName ? _self.optionName : optionName // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as ListingType,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,nights: freezed == nights ? _self.nights : nights // ignore: cast_nullable_to_non_nullable
as int?,startsOn: freezed == startsOn ? _self.startsOn : startsOn // ignore: cast_nullable_to_non_nullable
as CalendarDate?,endsOn: freezed == endsOn ? _self.endsOn : endsOn // ignore: cast_nullable_to_non_nullable
as CalendarDate?,adults: freezed == adults ? _self.adults : adults // ignore: cast_nullable_to_non_nullable
as int?,kids: freezed == kids ? _self.kids : kids // ignore: cast_nullable_to_non_nullable
as int?,unitPrice: null == unitPrice ? _self.unitPrice : unitPrice // ignore: cast_nullable_to_non_nullable
as Money,lineTotal: null == lineTotal ? _self.lineTotal : lineTotal // ignore: cast_nullable_to_non_nullable
as Money,
  ));
}

/// Create a copy of BookingLine
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get unitPrice {
  
  return $MoneyCopyWith<$Res>(_self.unitPrice, (value) {
    return _then(_self.copyWith(unitPrice: value));
  });
}/// Create a copy of BookingLine
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get lineTotal {
  
  return $MoneyCopyWith<$Res>(_self.lineTotal, (value) {
    return _then(_self.copyWith(lineTotal: value));
  });
}
}

// dart format on
