// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'listing_profile.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
ListingProfile _$ListingProfileFromJson(
  Map<String, dynamic> json
) {
        switch (json['type']) {
                  case 'tour':
          return TourProfile.fromJson(
            json
          );
                case 'hotel':
          return HotelProfile.fromJson(
            json
          );
                case 'visa':
          return VisaProfile.fromJson(
            json
          );
        
          default:
            throw CheckedFromJsonException(
  json,
  'type',
  'ListingProfile',
  'Invalid union type "${json['type']}"!'
);
        }
      
}

/// @nodoc
mixin _$ListingProfile {



  /// Serializes this ListingProfile to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ListingProfile);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ListingProfile()';
}


}

/// @nodoc
class $ListingProfileCopyWith<$Res>  {
$ListingProfileCopyWith(ListingProfile _, $Res Function(ListingProfile) __);
}


/// Adds pattern-matching-related methods to [ListingProfile].
extension ListingProfilePatterns on ListingProfile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( TourProfile value)?  tour,TResult Function( HotelProfile value)?  hotel,TResult Function( VisaProfile value)?  visa,required TResult orElse(),}){
final _that = this;
switch (_that) {
case TourProfile() when tour != null:
return tour(_that);case HotelProfile() when hotel != null:
return hotel(_that);case VisaProfile() when visa != null:
return visa(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( TourProfile value)  tour,required TResult Function( HotelProfile value)  hotel,required TResult Function( VisaProfile value)  visa,}){
final _that = this;
switch (_that) {
case TourProfile():
return tour(_that);case HotelProfile():
return hotel(_that);case VisaProfile():
return visa(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( TourProfile value)?  tour,TResult? Function( HotelProfile value)?  hotel,TResult? Function( VisaProfile value)?  visa,}){
final _that = this;
switch (_that) {
case TourProfile() when tour != null:
return tour(_that);case HotelProfile() when hotel != null:
return hotel(_that);case VisaProfile() when visa != null:
return visa(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int? maxAdults,  int? maxKids,  int? baggageAllowanceKg,  String? meetingPoint,  List<String> inclusions, @CalendarDateConverter()  CalendarDate? departsOn, @CalendarDateConverter()  CalendarDate? returnsOn)?  tour,TResult Function( int? maxAdults,  List<String> amenities,  String? checkInTime,  String? checkOutTime)?  hotel,TResult Function( int? processingDaysMin,  int? processingDaysMax,  int? validityDays,  List<String> requirements)?  visa,required TResult orElse(),}) {final _that = this;
switch (_that) {
case TourProfile() when tour != null:
return tour(_that.maxAdults,_that.maxKids,_that.baggageAllowanceKg,_that.meetingPoint,_that.inclusions,_that.departsOn,_that.returnsOn);case HotelProfile() when hotel != null:
return hotel(_that.maxAdults,_that.amenities,_that.checkInTime,_that.checkOutTime);case VisaProfile() when visa != null:
return visa(_that.processingDaysMin,_that.processingDaysMax,_that.validityDays,_that.requirements);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int? maxAdults,  int? maxKids,  int? baggageAllowanceKg,  String? meetingPoint,  List<String> inclusions, @CalendarDateConverter()  CalendarDate? departsOn, @CalendarDateConverter()  CalendarDate? returnsOn)  tour,required TResult Function( int? maxAdults,  List<String> amenities,  String? checkInTime,  String? checkOutTime)  hotel,required TResult Function( int? processingDaysMin,  int? processingDaysMax,  int? validityDays,  List<String> requirements)  visa,}) {final _that = this;
switch (_that) {
case TourProfile():
return tour(_that.maxAdults,_that.maxKids,_that.baggageAllowanceKg,_that.meetingPoint,_that.inclusions,_that.departsOn,_that.returnsOn);case HotelProfile():
return hotel(_that.maxAdults,_that.amenities,_that.checkInTime,_that.checkOutTime);case VisaProfile():
return visa(_that.processingDaysMin,_that.processingDaysMax,_that.validityDays,_that.requirements);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int? maxAdults,  int? maxKids,  int? baggageAllowanceKg,  String? meetingPoint,  List<String> inclusions, @CalendarDateConverter()  CalendarDate? departsOn, @CalendarDateConverter()  CalendarDate? returnsOn)?  tour,TResult? Function( int? maxAdults,  List<String> amenities,  String? checkInTime,  String? checkOutTime)?  hotel,TResult? Function( int? processingDaysMin,  int? processingDaysMax,  int? validityDays,  List<String> requirements)?  visa,}) {final _that = this;
switch (_that) {
case TourProfile() when tour != null:
return tour(_that.maxAdults,_that.maxKids,_that.baggageAllowanceKg,_that.meetingPoint,_that.inclusions,_that.departsOn,_that.returnsOn);case HotelProfile() when hotel != null:
return hotel(_that.maxAdults,_that.amenities,_that.checkInTime,_that.checkOutTime);case VisaProfile() when visa != null:
return visa(_that.processingDaysMin,_that.processingDaysMax,_that.validityDays,_that.requirements);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class TourProfile implements ListingProfile {
  const TourProfile({this.maxAdults, this.maxKids, this.baggageAllowanceKg, this.meetingPoint,  List<String> inclusions = const <String>[], @CalendarDateConverter() this.departsOn, @CalendarDateConverter() this.returnsOn,  String? $type}): _inclusions = inclusions,$type = $type ?? 'tour';
  factory TourProfile.fromJson(Map<String, dynamic> json) => _$TourProfileFromJson(json);

 final  int? maxAdults;
 final  int? maxKids;
 final  int? baggageAllowanceKg;
 final  String? meetingPoint;
 final  List<String> _inclusions;
@JsonKey() List<String> get inclusions {
  if (_inclusions is EqualUnmodifiableListView) return _inclusions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_inclusions);
}

@CalendarDateConverter() final  CalendarDate? departsOn;
@CalendarDateConverter() final  CalendarDate? returnsOn;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of ListingProfile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TourProfileCopyWith<TourProfile> get copyWith => _$TourProfileCopyWithImpl<TourProfile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TourProfileToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TourProfile&&(identical(other.maxAdults, maxAdults) || other.maxAdults == maxAdults)&&(identical(other.maxKids, maxKids) || other.maxKids == maxKids)&&(identical(other.baggageAllowanceKg, baggageAllowanceKg) || other.baggageAllowanceKg == baggageAllowanceKg)&&(identical(other.meetingPoint, meetingPoint) || other.meetingPoint == meetingPoint)&&const DeepCollectionEquality().equals(other.inclusions, _inclusions)&&(identical(other.departsOn, departsOn) || other.departsOn == departsOn)&&(identical(other.returnsOn, returnsOn) || other.returnsOn == returnsOn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,maxAdults,maxKids,baggageAllowanceKg,meetingPoint,const DeepCollectionEquality().hash(_inclusions),departsOn,returnsOn);
}

@override
String toString() {
    return 'ListingProfile.tour(maxAdults: $maxAdults, maxKids: $maxKids, baggageAllowanceKg: $baggageAllowanceKg, meetingPoint: $meetingPoint, inclusions: $inclusions, departsOn: $departsOn, returnsOn: $returnsOn)';
}


}

/// @nodoc
abstract mixin class $TourProfileCopyWith<$Res> implements $ListingProfileCopyWith<$Res> {
  factory $TourProfileCopyWith(TourProfile value, $Res Function(TourProfile) _then) = _$TourProfileCopyWithImpl;
@useResult
$Res call({
 int? maxAdults, int? maxKids, int? baggageAllowanceKg, String? meetingPoint, List<String> inclusions,@CalendarDateConverter() CalendarDate? departsOn,@CalendarDateConverter() CalendarDate? returnsOn
});




}
/// @nodoc
class _$TourProfileCopyWithImpl<$Res>
    implements $TourProfileCopyWith<$Res> {
  _$TourProfileCopyWithImpl(this._self, this._then);

  final TourProfile _self;
  final $Res Function(TourProfile) _then;

/// Create a copy of ListingProfile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? maxAdults = freezed,Object? maxKids = freezed,Object? baggageAllowanceKg = freezed,Object? meetingPoint = freezed,Object? inclusions = null,Object? departsOn = freezed,Object? returnsOn = freezed,}) {
  return _then(TourProfile(
maxAdults: freezed == maxAdults ? _self.maxAdults : maxAdults // ignore: cast_nullable_to_non_nullable
as int?,maxKids: freezed == maxKids ? _self.maxKids : maxKids // ignore: cast_nullable_to_non_nullable
as int?,baggageAllowanceKg: freezed == baggageAllowanceKg ? _self.baggageAllowanceKg : baggageAllowanceKg // ignore: cast_nullable_to_non_nullable
as int?,meetingPoint: freezed == meetingPoint ? _self.meetingPoint : meetingPoint // ignore: cast_nullable_to_non_nullable
as String?,inclusions: null == inclusions ? _self._inclusions : inclusions // ignore: cast_nullable_to_non_nullable
as List<String>,departsOn: freezed == departsOn ? _self.departsOn : departsOn // ignore: cast_nullable_to_non_nullable
as CalendarDate?,returnsOn: freezed == returnsOn ? _self.returnsOn : returnsOn // ignore: cast_nullable_to_non_nullable
as CalendarDate?,
  ));
}


}

/// @nodoc
@JsonSerializable()

class HotelProfile implements ListingProfile {
  const HotelProfile({this.maxAdults,  List<String> amenities = const <String>[], this.checkInTime, this.checkOutTime,  String? $type}): _amenities = amenities,$type = $type ?? 'hotel';
  factory HotelProfile.fromJson(Map<String, dynamic> json) => _$HotelProfileFromJson(json);

 final  int? maxAdults;
 final  List<String> _amenities;
@JsonKey() List<String> get amenities {
  if (_amenities is EqualUnmodifiableListView) return _amenities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_amenities);
}

 final  String? checkInTime;
 final  String? checkOutTime;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of ListingProfile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HotelProfileCopyWith<HotelProfile> get copyWith => _$HotelProfileCopyWithImpl<HotelProfile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HotelProfileToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is HotelProfile&&(identical(other.maxAdults, maxAdults) || other.maxAdults == maxAdults)&&const DeepCollectionEquality().equals(other.amenities, _amenities)&&(identical(other.checkInTime, checkInTime) || other.checkInTime == checkInTime)&&(identical(other.checkOutTime, checkOutTime) || other.checkOutTime == checkOutTime));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,maxAdults,const DeepCollectionEquality().hash(_amenities),checkInTime,checkOutTime);
}

@override
String toString() {
    return 'ListingProfile.hotel(maxAdults: $maxAdults, amenities: $amenities, checkInTime: $checkInTime, checkOutTime: $checkOutTime)';
}


}

/// @nodoc
abstract mixin class $HotelProfileCopyWith<$Res> implements $ListingProfileCopyWith<$Res> {
  factory $HotelProfileCopyWith(HotelProfile value, $Res Function(HotelProfile) _then) = _$HotelProfileCopyWithImpl;
@useResult
$Res call({
 int? maxAdults, List<String> amenities, String? checkInTime, String? checkOutTime
});




}
/// @nodoc
class _$HotelProfileCopyWithImpl<$Res>
    implements $HotelProfileCopyWith<$Res> {
  _$HotelProfileCopyWithImpl(this._self, this._then);

  final HotelProfile _self;
  final $Res Function(HotelProfile) _then;

/// Create a copy of ListingProfile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? maxAdults = freezed,Object? amenities = null,Object? checkInTime = freezed,Object? checkOutTime = freezed,}) {
  return _then(HotelProfile(
maxAdults: freezed == maxAdults ? _self.maxAdults : maxAdults // ignore: cast_nullable_to_non_nullable
as int?,amenities: null == amenities ? _self._amenities : amenities // ignore: cast_nullable_to_non_nullable
as List<String>,checkInTime: freezed == checkInTime ? _self.checkInTime : checkInTime // ignore: cast_nullable_to_non_nullable
as String?,checkOutTime: freezed == checkOutTime ? _self.checkOutTime : checkOutTime // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
@JsonSerializable()

class VisaProfile implements ListingProfile {
  const VisaProfile({this.processingDaysMin, this.processingDaysMax, this.validityDays,  List<String> requirements = const <String>[],  String? $type}): _requirements = requirements,$type = $type ?? 'visa';
  factory VisaProfile.fromJson(Map<String, dynamic> json) => _$VisaProfileFromJson(json);

 final  int? processingDaysMin;
 final  int? processingDaysMax;
 final  int? validityDays;
 final  List<String> _requirements;
@JsonKey() List<String> get requirements {
  if (_requirements is EqualUnmodifiableListView) return _requirements;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_requirements);
}


@JsonKey(name: 'type')
final String $type;


/// Create a copy of ListingProfile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VisaProfileCopyWith<VisaProfile> get copyWith => _$VisaProfileCopyWithImpl<VisaProfile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VisaProfileToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is VisaProfile&&(identical(other.processingDaysMin, processingDaysMin) || other.processingDaysMin == processingDaysMin)&&(identical(other.processingDaysMax, processingDaysMax) || other.processingDaysMax == processingDaysMax)&&(identical(other.validityDays, validityDays) || other.validityDays == validityDays)&&const DeepCollectionEquality().equals(other.requirements, _requirements));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,processingDaysMin,processingDaysMax,validityDays,const DeepCollectionEquality().hash(_requirements));
}

@override
String toString() {
    return 'ListingProfile.visa(processingDaysMin: $processingDaysMin, processingDaysMax: $processingDaysMax, validityDays: $validityDays, requirements: $requirements)';
}


}

/// @nodoc
abstract mixin class $VisaProfileCopyWith<$Res> implements $ListingProfileCopyWith<$Res> {
  factory $VisaProfileCopyWith(VisaProfile value, $Res Function(VisaProfile) _then) = _$VisaProfileCopyWithImpl;
@useResult
$Res call({
 int? processingDaysMin, int? processingDaysMax, int? validityDays, List<String> requirements
});




}
/// @nodoc
class _$VisaProfileCopyWithImpl<$Res>
    implements $VisaProfileCopyWith<$Res> {
  _$VisaProfileCopyWithImpl(this._self, this._then);

  final VisaProfile _self;
  final $Res Function(VisaProfile) _then;

/// Create a copy of ListingProfile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? processingDaysMin = freezed,Object? processingDaysMax = freezed,Object? validityDays = freezed,Object? requirements = null,}) {
  return _then(VisaProfile(
processingDaysMin: freezed == processingDaysMin ? _self.processingDaysMin : processingDaysMin // ignore: cast_nullable_to_non_nullable
as int?,processingDaysMax: freezed == processingDaysMax ? _self.processingDaysMax : processingDaysMax // ignore: cast_nullable_to_non_nullable
as int?,validityDays: freezed == validityDays ? _self.validityDays : validityDays // ignore: cast_nullable_to_non_nullable
as int?,requirements: null == requirements ? _self._requirements : requirements // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
