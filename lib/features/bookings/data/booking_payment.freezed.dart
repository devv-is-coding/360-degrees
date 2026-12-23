// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'booking_payment.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BookingPayment {

 String get reference; Money get amount;@JsonKey(unknownEnumValue: PaymentMethod.unknown) PaymentMethod get method;@JsonKey(unknownEnumValue: PaymentState.unknown) PaymentState get status;@UtcDateTimeConverter() DateTime? get paidAt;
/// Create a copy of BookingPayment
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingPaymentCopyWith<BookingPayment> get copyWith => _$BookingPaymentCopyWithImpl<BookingPayment>(this as BookingPayment, _$identity);

  /// Serializes this BookingPayment to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BookingPayment;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingPayment&&(identical(other.reference, _this.reference) || other.reference == _this.reference)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.method, _this.method) || other.method == _this.method)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.paidAt, _this.paidAt) || other.paidAt == _this.paidAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BookingPayment;
  return Object.hash(runtimeType,_this.reference,_this.amount,_this.method,_this.status,_this.paidAt);
}

@override
String toString() {
  final _this = this as BookingPayment;
  return 'BookingPayment(reference: ${_this.reference}, amount: ${_this.amount}, method: ${_this.method}, status: ${_this.status}, paidAt: ${_this.paidAt})';
}


}

/// @nodoc
abstract mixin class $BookingPaymentCopyWith<$Res>  {
  factory $BookingPaymentCopyWith(BookingPayment value, $Res Function(BookingPayment) _then) = _$BookingPaymentCopyWithImpl;
@useResult
$Res call({
 String reference, Money amount,@JsonKey(unknownEnumValue: PaymentMethod.unknown) PaymentMethod method,@JsonKey(unknownEnumValue: PaymentState.unknown) PaymentState status,@UtcDateTimeConverter() DateTime? paidAt
});


$MoneyCopyWith<$Res> get amount;

}
/// @nodoc
class _$BookingPaymentCopyWithImpl<$Res>
    implements $BookingPaymentCopyWith<$Res> {
  _$BookingPaymentCopyWithImpl(this._self, this._then);

  final BookingPayment _self;
  final $Res Function(BookingPayment) _then;

/// Create a copy of BookingPayment
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? reference = null,Object? amount = null,Object? method = null,Object? status = null,Object? paidAt = freezed,}) {
  return _then(BookingPayment(
reference: null == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as Money,method: null == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as PaymentMethod,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as PaymentState,paidAt: freezed == paidAt ? _self.paidAt : paidAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of BookingPayment
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get amount {
  
  return $MoneyCopyWith<$Res>(_self.amount, (value) {
    return _then(_self.copyWith(amount: value));
  });
}
}


/// Adds pattern-matching-related methods to [BookingPayment].
extension BookingPaymentPatterns on BookingPayment {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookingPayment value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookingPayment() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookingPayment value)  $default,){
final _that = this;
switch (_that) {
case _BookingPayment():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookingPayment value)?  $default,){
final _that = this;
switch (_that) {
case _BookingPayment() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String reference,  Money amount, @JsonKey(unknownEnumValue: PaymentMethod.unknown)  PaymentMethod method, @JsonKey(unknownEnumValue: PaymentState.unknown)  PaymentState status, @UtcDateTimeConverter()  DateTime? paidAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookingPayment() when $default != null:
return $default(_that.reference,_that.amount,_that.method,_that.status,_that.paidAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String reference,  Money amount, @JsonKey(unknownEnumValue: PaymentMethod.unknown)  PaymentMethod method, @JsonKey(unknownEnumValue: PaymentState.unknown)  PaymentState status, @UtcDateTimeConverter()  DateTime? paidAt)  $default,) {final _that = this;
switch (_that) {
case _BookingPayment():
return $default(_that.reference,_that.amount,_that.method,_that.status,_that.paidAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String reference,  Money amount, @JsonKey(unknownEnumValue: PaymentMethod.unknown)  PaymentMethod method, @JsonKey(unknownEnumValue: PaymentState.unknown)  PaymentState status, @UtcDateTimeConverter()  DateTime? paidAt)?  $default,) {final _that = this;
switch (_that) {
case _BookingPayment() when $default != null:
return $default(_that.reference,_that.amount,_that.method,_that.status,_that.paidAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BookingPayment implements BookingPayment {
  const _BookingPayment({required this.reference, required this.amount, @JsonKey(unknownEnumValue: PaymentMethod.unknown) required this.method, @JsonKey(unknownEnumValue: PaymentState.unknown) required this.status, @UtcDateTimeConverter() required this.paidAt});
  factory _BookingPayment.fromJson(Map<String, dynamic> json) => _$BookingPaymentFromJson(json);

@override final  String reference;
@override final  Money amount;
@override@JsonKey(unknownEnumValue: PaymentMethod.unknown) final  PaymentMethod method;
@override@JsonKey(unknownEnumValue: PaymentState.unknown) final  PaymentState status;
@override@UtcDateTimeConverter() final  DateTime? paidAt;

/// Create a copy of BookingPayment
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingPaymentCopyWith<_BookingPayment> get copyWith => __$BookingPaymentCopyWithImpl<_BookingPayment>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BookingPaymentToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookingPayment&&(identical(other.reference, reference) || other.reference == reference)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.method, method) || other.method == method)&&(identical(other.status, status) || other.status == status)&&(identical(other.paidAt, paidAt) || other.paidAt == paidAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,reference,amount,method,status,paidAt);
}

@override
String toString() {
    return 'BookingPayment(reference: $reference, amount: $amount, method: $method, status: $status, paidAt: $paidAt)';
}


}

/// @nodoc
abstract mixin class _$BookingPaymentCopyWith<$Res> implements $BookingPaymentCopyWith<$Res> {
  factory _$BookingPaymentCopyWith(_BookingPayment value, $Res Function(_BookingPayment) _then) = __$BookingPaymentCopyWithImpl;
@override @useResult
$Res call({
 String reference, Money amount,@JsonKey(unknownEnumValue: PaymentMethod.unknown) PaymentMethod method,@JsonKey(unknownEnumValue: PaymentState.unknown) PaymentState status,@UtcDateTimeConverter() DateTime? paidAt
});


@override $MoneyCopyWith<$Res> get amount;

}
/// @nodoc
class __$BookingPaymentCopyWithImpl<$Res>
    implements _$BookingPaymentCopyWith<$Res> {
  __$BookingPaymentCopyWithImpl(this._self, this._then);

  final _BookingPayment _self;
  final $Res Function(_BookingPayment) _then;

/// Create a copy of BookingPayment
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? reference = null,Object? amount = null,Object? method = null,Object? status = null,Object? paidAt = freezed,}) {
  return _then(_BookingPayment(
reference: null == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as Money,method: null == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as PaymentMethod,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as PaymentState,paidAt: freezed == paidAt ? _self.paidAt : paidAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

/// Create a copy of BookingPayment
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
