// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transfer_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TransferRequest {

 int get id;@JsonKey(unknownEnumValue: TransferStatus.unknown) TransferStatus get status;@JsonKey(readValue: _agencyName) String get fromAgency;@JsonKey(readValue: _agencyName) String get toAgency; String? get declineReason;
/// Create a copy of TransferRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransferRequestCopyWith<TransferRequest> get copyWith => _$TransferRequestCopyWithImpl<TransferRequest>(this as TransferRequest, _$identity);

  /// Serializes this TransferRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TransferRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransferRequest&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.fromAgency, _this.fromAgency) || other.fromAgency == _this.fromAgency)&&(identical(other.toAgency, _this.toAgency) || other.toAgency == _this.toAgency)&&(identical(other.declineReason, _this.declineReason) || other.declineReason == _this.declineReason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TransferRequest;
  return Object.hash(runtimeType,_this.id,_this.status,_this.fromAgency,_this.toAgency,_this.declineReason);
}

@override
String toString() {
  final _this = this as TransferRequest;
  return 'TransferRequest(id: ${_this.id}, status: ${_this.status}, fromAgency: ${_this.fromAgency}, toAgency: ${_this.toAgency}, declineReason: ${_this.declineReason})';
}


}

/// @nodoc
abstract mixin class $TransferRequestCopyWith<$Res>  {
  factory $TransferRequestCopyWith(TransferRequest value, $Res Function(TransferRequest) _then) = _$TransferRequestCopyWithImpl;
@useResult
$Res call({
 int id,@JsonKey(unknownEnumValue: TransferStatus.unknown) TransferStatus status,@JsonKey(readValue: _agencyName) String fromAgency,@JsonKey(readValue: _agencyName) String toAgency, String? declineReason
});




}
/// @nodoc
class _$TransferRequestCopyWithImpl<$Res>
    implements $TransferRequestCopyWith<$Res> {
  _$TransferRequestCopyWithImpl(this._self, this._then);

  final TransferRequest _self;
  final $Res Function(TransferRequest) _then;

/// Create a copy of TransferRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? status = null,Object? fromAgency = null,Object? toAgency = null,Object? declineReason = freezed,}) {
  return _then(TransferRequest(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TransferStatus,fromAgency: null == fromAgency ? _self.fromAgency : fromAgency // ignore: cast_nullable_to_non_nullable
as String,toAgency: null == toAgency ? _self.toAgency : toAgency // ignore: cast_nullable_to_non_nullable
as String,declineReason: freezed == declineReason ? _self.declineReason : declineReason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TransferRequest].
extension TransferRequestPatterns on TransferRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TransferRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TransferRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TransferRequest value)  $default,){
final _that = this;
switch (_that) {
case _TransferRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TransferRequest value)?  $default,){
final _that = this;
switch (_that) {
case _TransferRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id, @JsonKey(unknownEnumValue: TransferStatus.unknown)  TransferStatus status, @JsonKey(readValue: _agencyName)  String fromAgency, @JsonKey(readValue: _agencyName)  String toAgency,  String? declineReason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TransferRequest() when $default != null:
return $default(_that.id,_that.status,_that.fromAgency,_that.toAgency,_that.declineReason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id, @JsonKey(unknownEnumValue: TransferStatus.unknown)  TransferStatus status, @JsonKey(readValue: _agencyName)  String fromAgency, @JsonKey(readValue: _agencyName)  String toAgency,  String? declineReason)  $default,) {final _that = this;
switch (_that) {
case _TransferRequest():
return $default(_that.id,_that.status,_that.fromAgency,_that.toAgency,_that.declineReason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id, @JsonKey(unknownEnumValue: TransferStatus.unknown)  TransferStatus status, @JsonKey(readValue: _agencyName)  String fromAgency, @JsonKey(readValue: _agencyName)  String toAgency,  String? declineReason)?  $default,) {final _that = this;
switch (_that) {
case _TransferRequest() when $default != null:
return $default(_that.id,_that.status,_that.fromAgency,_that.toAgency,_that.declineReason);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TransferRequest implements TransferRequest {
  const _TransferRequest({required this.id, @JsonKey(unknownEnumValue: TransferStatus.unknown) required this.status, @JsonKey(readValue: _agencyName) required this.fromAgency, @JsonKey(readValue: _agencyName) required this.toAgency, required this.declineReason});
  factory _TransferRequest.fromJson(Map<String, dynamic> json) => _$TransferRequestFromJson(json);

@override final  int id;
@override@JsonKey(unknownEnumValue: TransferStatus.unknown) final  TransferStatus status;
@override@JsonKey(readValue: _agencyName) final  String fromAgency;
@override@JsonKey(readValue: _agencyName) final  String toAgency;
@override final  String? declineReason;

/// Create a copy of TransferRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TransferRequestCopyWith<_TransferRequest> get copyWith => __$TransferRequestCopyWithImpl<_TransferRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TransferRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TransferRequest&&(identical(other.id, id) || other.id == id)&&(identical(other.status, status) || other.status == status)&&(identical(other.fromAgency, fromAgency) || other.fromAgency == fromAgency)&&(identical(other.toAgency, toAgency) || other.toAgency == toAgency)&&(identical(other.declineReason, declineReason) || other.declineReason == declineReason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,status,fromAgency,toAgency,declineReason);
}

@override
String toString() {
    return 'TransferRequest(id: $id, status: $status, fromAgency: $fromAgency, toAgency: $toAgency, declineReason: $declineReason)';
}


}

/// @nodoc
abstract mixin class _$TransferRequestCopyWith<$Res> implements $TransferRequestCopyWith<$Res> {
  factory _$TransferRequestCopyWith(_TransferRequest value, $Res Function(_TransferRequest) _then) = __$TransferRequestCopyWithImpl;
@override @useResult
$Res call({
 int id,@JsonKey(unknownEnumValue: TransferStatus.unknown) TransferStatus status,@JsonKey(readValue: _agencyName) String fromAgency,@JsonKey(readValue: _agencyName) String toAgency, String? declineReason
});




}
/// @nodoc
class __$TransferRequestCopyWithImpl<$Res>
    implements _$TransferRequestCopyWith<$Res> {
  __$TransferRequestCopyWithImpl(this._self, this._then);

  final _TransferRequest _self;
  final $Res Function(_TransferRequest) _then;

/// Create a copy of TransferRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? status = null,Object? fromAgency = null,Object? toAgency = null,Object? declineReason = freezed,}) {
  return _then(_TransferRequest(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TransferStatus,fromAgency: null == fromAgency ? _self.fromAgency : fromAgency // ignore: cast_nullable_to_non_nullable
as String,toAgency: null == toAgency ? _self.toAgency : toAgency // ignore: cast_nullable_to_non_nullable
as String,declineReason: freezed == declineReason ? _self.declineReason : declineReason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
