// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'booking_refund.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BookingRefund {

 int get id;@JsonKey(unknownEnumValue: RefundStatus.unknown) RefundStatus get status; Money get amount; String? get reason; String? get decisionReason;@UtcDateTimeConverter() DateTime? get requestedAt;
/// Create a copy of BookingRefund
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingRefundCopyWith<BookingRefund> get copyWith => _$BookingRefundCopyWithImpl<BookingRefund>(this as BookingRefund, _$identity);

  /// Serializes this BookingRefund to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BookingRefund;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingRefund&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.reason, _this.reason) || other.reason == _this.reason)&&(identical(other.decisionReason, _this.decisionReason) || other.decisionReason == _this.decisionReason)&&(identical(other.requestedAt, _this.requestedAt) || other.requestedAt == _this.requestedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BookingRefund;
  return Object.hash(runtimeType,_this.id,_this.status,_this.amount,_this.reason,_this.decisionReason,_this.requestedAt);
}

@override
String toString() {
  final _this = this as BookingRefund;
  return 'BookingRefund(id: ${_this.id}, status: ${_this.status}, amount: ${_this.amount}, reason: ${_this.reason}, decisionReason: ${_this.decisionReason}, requestedAt: ${_this.requestedAt})';
}


}

/// @nodoc
abstract mixin class $BookingRefundCopyWith<$Res>  {
  factory $BookingRefundCopyWith(BookingRefund value, $Res Function(BookingRefund) _then) = _$BookingRefundCopyWithImpl;
@useResult
$Res call({
 int id,@JsonKey(unknownEnumValue: RefundStatus.unknown) RefundStatus status, Money amount, String? reason, String? decisionReason,@UtcDateTimeConverter() DateTime? requestedAt
});


$MoneyCopyWith<$Res> get amount;

}
/// @nodoc
class _$BookingRefundCopyWithImpl<$Res>
    implements $BookingRefundCopyWith<$Res> {
  _$BookingRefundCopyWithImpl(this._self, this._then);

  final BookingRefund _self;
  final $Res Function(BookingRefund) _then;

/// Create a copy of BookingRefund
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? status = null,Object? amount = null,Object? reason = freezed,Object? decisionReason = freezed,Object? requestedAt = freezed,}) {
  return _then(BookingRefund(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as RefundStatus,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as Money,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,decisionReason: freezed == decisionReason ? _self.decisionReason : decisionReason // ignore: cast_nullable_to_non_nullable
as String?,requestedAt: freezed == requestedAt ? _self.requestedAt : requestedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of BookingRefund
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get amount {
  
  return $MoneyCopyWith<$Res>(_self.amount, (value) {
    return _then(_self.copyWith(amount: value));
  });
}
}


/// Adds pattern-matching-related methods to [BookingRefund].
extension BookingRefundPatterns on BookingRefund {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookingRefund value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookingRefund() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookingRefund value)  $default,){
final _that = this;
switch (_that) {
case _BookingRefund():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookingRefund value)?  $default,){
final _that = this;
switch (_that) {
case _BookingRefund() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id, @JsonKey(unknownEnumValue: RefundStatus.unknown)  RefundStatus status,  Money amount,  String? reason,  String? decisionReason, @UtcDateTimeConverter()  DateTime? requestedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookingRefund() when $default != null:
return $default(_that.id,_that.status,_that.amount,_that.reason,_that.decisionReason,_that.requestedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id, @JsonKey(unknownEnumValue: RefundStatus.unknown)  RefundStatus status,  Money amount,  String? reason,  String? decisionReason, @UtcDateTimeConverter()  DateTime? requestedAt)  $default,) {final _that = this;
switch (_that) {
case _BookingRefund():
return $default(_that.id,_that.status,_that.amount,_that.reason,_that.decisionReason,_that.requestedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id, @JsonKey(unknownEnumValue: RefundStatus.unknown)  RefundStatus status,  Money amount,  String? reason,  String? decisionReason, @UtcDateTimeConverter()  DateTime? requestedAt)?  $default,) {final _that = this;
switch (_that) {
case _BookingRefund() when $default != null:
return $default(_that.id,_that.status,_that.amount,_that.reason,_that.decisionReason,_that.requestedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BookingRefund implements BookingRefund {
  const _BookingRefund({required this.id, @JsonKey(unknownEnumValue: RefundStatus.unknown) required this.status, required this.amount, required this.reason, required this.decisionReason, @UtcDateTimeConverter() required this.requestedAt});
  factory _BookingRefund.fromJson(Map<String, dynamic> json) => _$BookingRefundFromJson(json);

@override final  int id;
@override@JsonKey(unknownEnumValue: RefundStatus.unknown) final  RefundStatus status;
@override final  Money amount;
@override final  String? reason;
@override final  String? decisionReason;
@override@UtcDateTimeConverter() final  DateTime? requestedAt;

/// Create a copy of BookingRefund
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingRefundCopyWith<_BookingRefund> get copyWith => __$BookingRefundCopyWithImpl<_BookingRefund>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BookingRefundToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookingRefund&&(identical(other.id, id) || other.id == id)&&(identical(other.status, status) || other.status == status)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.decisionReason, decisionReason) || other.decisionReason == decisionReason)&&(identical(other.requestedAt, requestedAt) || other.requestedAt == requestedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,status,amount,reason,decisionReason,requestedAt);
}

@override
String toString() {
    return 'BookingRefund(id: $id, status: $status, amount: $amount, reason: $reason, decisionReason: $decisionReason, requestedAt: $requestedAt)';
}


}

/// @nodoc
abstract mixin class _$BookingRefundCopyWith<$Res> implements $BookingRefundCopyWith<$Res> {
  factory _$BookingRefundCopyWith(_BookingRefund value, $Res Function(_BookingRefund) _then) = __$BookingRefundCopyWithImpl;
@override @useResult
$Res call({
 int id,@JsonKey(unknownEnumValue: RefundStatus.unknown) RefundStatus status, Money amount, String? reason, String? decisionReason,@UtcDateTimeConverter() DateTime? requestedAt
});


@override $MoneyCopyWith<$Res> get amount;

}
/// @nodoc
class __$BookingRefundCopyWithImpl<$Res>
    implements _$BookingRefundCopyWith<$Res> {
  __$BookingRefundCopyWithImpl(this._self, this._then);

  final _BookingRefund _self;
  final $Res Function(_BookingRefund) _then;

/// Create a copy of BookingRefund
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? status = null,Object? amount = null,Object? reason = freezed,Object? decisionReason = freezed,Object? requestedAt = freezed,}) {
  return _then(_BookingRefund(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as RefundStatus,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as Money,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,decisionReason: freezed == decisionReason ? _self.decisionReason : decisionReason // ignore: cast_nullable_to_non_nullable
as String?,requestedAt: freezed == requestedAt ? _self.requestedAt : requestedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

/// Create a copy of BookingRefund
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get amount {
  
  return $MoneyCopyWith<$Res>(_self.amount, (value) {
    return _then(_self.copyWith(amount: value));
  });
}
}

// dart format on
