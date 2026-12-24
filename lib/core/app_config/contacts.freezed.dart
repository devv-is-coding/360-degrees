// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'contacts.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Contacts {

 String? get email; String? get phone; Uri? get messengerUrl; String? get address; String? get openingHours;
/// Create a copy of Contacts
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContactsCopyWith<Contacts> get copyWith => _$ContactsCopyWithImpl<Contacts>(this as Contacts, _$identity);

  /// Serializes this Contacts to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Contacts;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Contacts&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.messengerUrl, _this.messengerUrl) || other.messengerUrl == _this.messengerUrl)&&(identical(other.address, _this.address) || other.address == _this.address)&&(identical(other.openingHours, _this.openingHours) || other.openingHours == _this.openingHours));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Contacts;
  return Object.hash(runtimeType,_this.email,_this.phone,_this.messengerUrl,_this.address,_this.openingHours);
}

@override
String toString() {
  final _this = this as Contacts;
  return 'Contacts(email: ${_this.email}, phone: ${_this.phone}, messengerUrl: ${_this.messengerUrl}, address: ${_this.address}, openingHours: ${_this.openingHours})';
}


}

/// @nodoc
abstract mixin class $ContactsCopyWith<$Res>  {
  factory $ContactsCopyWith(Contacts value, $Res Function(Contacts) _then) = _$ContactsCopyWithImpl;
@useResult
$Res call({
 String? email, String? phone, Uri? messengerUrl, String? address, String? openingHours
});




}
/// @nodoc
class _$ContactsCopyWithImpl<$Res>
    implements $ContactsCopyWith<$Res> {
  _$ContactsCopyWithImpl(this._self, this._then);

  final Contacts _self;
  final $Res Function(Contacts) _then;

/// Create a copy of Contacts
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? email = freezed,Object? phone = freezed,Object? messengerUrl = freezed,Object? address = freezed,Object? openingHours = freezed,}) {
  return _then(Contacts(
email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,messengerUrl: freezed == messengerUrl ? _self.messengerUrl : messengerUrl // ignore: cast_nullable_to_non_nullable
as Uri?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,openingHours: freezed == openingHours ? _self.openingHours : openingHours // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Contacts].
extension ContactsPatterns on Contacts {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Contacts value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Contacts() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Contacts value)  $default,){
final _that = this;
switch (_that) {
case _Contacts():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Contacts value)?  $default,){
final _that = this;
switch (_that) {
case _Contacts() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? email,  String? phone,  Uri? messengerUrl,  String? address,  String? openingHours)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Contacts() when $default != null:
return $default(_that.email,_that.phone,_that.messengerUrl,_that.address,_that.openingHours);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? email,  String? phone,  Uri? messengerUrl,  String? address,  String? openingHours)  $default,) {final _that = this;
switch (_that) {
case _Contacts():
return $default(_that.email,_that.phone,_that.messengerUrl,_that.address,_that.openingHours);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? email,  String? phone,  Uri? messengerUrl,  String? address,  String? openingHours)?  $default,) {final _that = this;
switch (_that) {
case _Contacts() when $default != null:
return $default(_that.email,_that.phone,_that.messengerUrl,_that.address,_that.openingHours);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Contacts extends Contacts {
  const _Contacts({required this.email, required this.phone, this.messengerUrl, this.address, this.openingHours}): super._();
  factory _Contacts.fromJson(Map<String, dynamic> json) => _$ContactsFromJson(json);

@override final  String? email;
@override final  String? phone;
@override final  Uri? messengerUrl;
@override final  String? address;
@override final  String? openingHours;

/// Create a copy of Contacts
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ContactsCopyWith<_Contacts> get copyWith => __$ContactsCopyWithImpl<_Contacts>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ContactsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Contacts&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.messengerUrl, messengerUrl) || other.messengerUrl == messengerUrl)&&(identical(other.address, address) || other.address == address)&&(identical(other.openingHours, openingHours) || other.openingHours == openingHours));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,email,phone,messengerUrl,address,openingHours);
}

@override
String toString() {
    return 'Contacts(email: $email, phone: $phone, messengerUrl: $messengerUrl, address: $address, openingHours: $openingHours)';
}


}

/// @nodoc
abstract mixin class _$ContactsCopyWith<$Res> implements $ContactsCopyWith<$Res> {
  factory _$ContactsCopyWith(_Contacts value, $Res Function(_Contacts) _then) = __$ContactsCopyWithImpl;
@override @useResult
$Res call({
 String? email, String? phone, Uri? messengerUrl, String? address, String? openingHours
});




}
/// @nodoc
class __$ContactsCopyWithImpl<$Res>
    implements _$ContactsCopyWith<$Res> {
  __$ContactsCopyWithImpl(this._self, this._then);

  final _Contacts _self;
  final $Res Function(_Contacts) _then;

/// Create a copy of Contacts
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? email = freezed,Object? phone = freezed,Object? messengerUrl = freezed,Object? address = freezed,Object? openingHours = freezed,}) {
  return _then(_Contacts(
email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,messengerUrl: freezed == messengerUrl ? _self.messengerUrl : messengerUrl // ignore: cast_nullable_to_non_nullable
as Uri?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,openingHours: freezed == openingHours ? _self.openingHours : openingHours // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
