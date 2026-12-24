// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'booking.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Booking {

 String get reference;@JsonKey(unknownEnumValue: BookingStatus.unknown) BookingStatus get status;@JsonKey(unknownEnumValue: BookingPaymentStatus.unknown) BookingPaymentStatus get paymentStatus;@JsonKey(unknownEnumValue: FulfilmentStatus.unknown) FulfilmentStatus get fulfilmentStatus; bool get reviewed; String? get rejectionReason; Money get total; Money get amountPaid; Money get amountRefunded; Money get balance;@UtcDateTimeConverter() DateTime? get expiresAt;@UtcDateTimeConverter() DateTime get createdAt; List<BookingLine> get lines; List<BookingRefund> get refunds;
/// Create a copy of Booking
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingCopyWith<Booking> get copyWith => _$BookingCopyWithImpl<Booking>(this as Booking, _$identity);

  /// Serializes this Booking to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Booking;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Booking&&(identical(other.reference, _this.reference) || other.reference == _this.reference)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.paymentStatus, _this.paymentStatus) || other.paymentStatus == _this.paymentStatus)&&(identical(other.fulfilmentStatus, _this.fulfilmentStatus) || other.fulfilmentStatus == _this.fulfilmentStatus)&&(identical(other.reviewed, _this.reviewed) || other.reviewed == _this.reviewed)&&(identical(other.rejectionReason, _this.rejectionReason) || other.rejectionReason == _this.rejectionReason)&&(identical(other.total, _this.total) || other.total == _this.total)&&(identical(other.amountPaid, _this.amountPaid) || other.amountPaid == _this.amountPaid)&&(identical(other.amountRefunded, _this.amountRefunded) || other.amountRefunded == _this.amountRefunded)&&(identical(other.balance, _this.balance) || other.balance == _this.balance)&&(identical(other.expiresAt, _this.expiresAt) || other.expiresAt == _this.expiresAt)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&const DeepCollectionEquality().equals(other.lines, _this.lines)&&const DeepCollectionEquality().equals(other.refunds, _this.refunds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Booking;
  return Object.hash(runtimeType,_this.reference,_this.status,_this.paymentStatus,_this.fulfilmentStatus,_this.reviewed,_this.rejectionReason,_this.total,_this.amountPaid,_this.amountRefunded,_this.balance,_this.expiresAt,_this.createdAt,const DeepCollectionEquality().hash(_this.lines),const DeepCollectionEquality().hash(_this.refunds));
}

@override
String toString() {
  final _this = this as Booking;
  return 'Booking(reference: ${_this.reference}, status: ${_this.status}, paymentStatus: ${_this.paymentStatus}, fulfilmentStatus: ${_this.fulfilmentStatus}, reviewed: ${_this.reviewed}, rejectionReason: ${_this.rejectionReason}, total: ${_this.total}, amountPaid: ${_this.amountPaid}, amountRefunded: ${_this.amountRefunded}, balance: ${_this.balance}, expiresAt: ${_this.expiresAt}, createdAt: ${_this.createdAt}, lines: ${_this.lines}, refunds: ${_this.refunds})';
}


}

/// @nodoc
abstract mixin class $BookingCopyWith<$Res>  {
  factory $BookingCopyWith(Booking value, $Res Function(Booking) _then) = _$BookingCopyWithImpl;
@useResult
$Res call({
 String reference,@JsonKey(unknownEnumValue: BookingStatus.unknown) BookingStatus status,@JsonKey(unknownEnumValue: BookingPaymentStatus.unknown) BookingPaymentStatus paymentStatus,@JsonKey(unknownEnumValue: FulfilmentStatus.unknown) FulfilmentStatus fulfilmentStatus, bool reviewed, String? rejectionReason, Money total, Money amountPaid, Money amountRefunded, Money balance,@UtcDateTimeConverter() DateTime? expiresAt,@UtcDateTimeConverter() DateTime createdAt, List<BookingLine> lines, List<BookingRefund> refunds
});


$MoneyCopyWith<$Res> get total;$MoneyCopyWith<$Res> get amountPaid;$MoneyCopyWith<$Res> get amountRefunded;$MoneyCopyWith<$Res> get balance;

}
/// @nodoc
class _$BookingCopyWithImpl<$Res>
    implements $BookingCopyWith<$Res> {
  _$BookingCopyWithImpl(this._self, this._then);

  final Booking _self;
  final $Res Function(Booking) _then;

/// Create a copy of Booking
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? reference = null,Object? status = null,Object? paymentStatus = null,Object? fulfilmentStatus = null,Object? reviewed = null,Object? rejectionReason = freezed,Object? total = null,Object? amountPaid = null,Object? amountRefunded = null,Object? balance = null,Object? expiresAt = freezed,Object? createdAt = null,Object? lines = null,Object? refunds = null,}) {
  return _then(Booking(
reference: null == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BookingStatus,paymentStatus: null == paymentStatus ? _self.paymentStatus : paymentStatus // ignore: cast_nullable_to_non_nullable
as BookingPaymentStatus,fulfilmentStatus: null == fulfilmentStatus ? _self.fulfilmentStatus : fulfilmentStatus // ignore: cast_nullable_to_non_nullable
as FulfilmentStatus,reviewed: null == reviewed ? _self.reviewed : reviewed // ignore: cast_nullable_to_non_nullable
as bool,rejectionReason: freezed == rejectionReason ? _self.rejectionReason : rejectionReason // ignore: cast_nullable_to_non_nullable
as String?,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as Money,amountPaid: null == amountPaid ? _self.amountPaid : amountPaid // ignore: cast_nullable_to_non_nullable
as Money,amountRefunded: null == amountRefunded ? _self.amountRefunded : amountRefunded // ignore: cast_nullable_to_non_nullable
as Money,balance: null == balance ? _self.balance : balance // ignore: cast_nullable_to_non_nullable
as Money,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,lines: null == lines ? _self.lines : lines // ignore: cast_nullable_to_non_nullable
as List<BookingLine>,refunds: null == refunds ? _self.refunds : refunds // ignore: cast_nullable_to_non_nullable
as List<BookingRefund>,
  ));
}
/// Create a copy of Booking
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get total {
  
  return $MoneyCopyWith<$Res>(_self.total, (value) {
    return _then(_self.copyWith(total: value));
  });
}/// Create a copy of Booking
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get amountPaid {
  
  return $MoneyCopyWith<$Res>(_self.amountPaid, (value) {
    return _then(_self.copyWith(amountPaid: value));
  });
}/// Create a copy of Booking
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get amountRefunded {
  
  return $MoneyCopyWith<$Res>(_self.amountRefunded, (value) {
    return _then(_self.copyWith(amountRefunded: value));
  });
}/// Create a copy of Booking
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get balance {
  
  return $MoneyCopyWith<$Res>(_self.balance, (value) {
    return _then(_self.copyWith(balance: value));
  });
}
}


/// Adds pattern-matching-related methods to [Booking].
extension BookingPatterns on Booking {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Booking value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Booking() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Booking value)  $default,){
final _that = this;
switch (_that) {
case _Booking():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Booking value)?  $default,){
final _that = this;
switch (_that) {
case _Booking() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String reference, @JsonKey(unknownEnumValue: BookingStatus.unknown)  BookingStatus status, @JsonKey(unknownEnumValue: BookingPaymentStatus.unknown)  BookingPaymentStatus paymentStatus, @JsonKey(unknownEnumValue: FulfilmentStatus.unknown)  FulfilmentStatus fulfilmentStatus,  bool reviewed,  String? rejectionReason,  Money total,  Money amountPaid,  Money amountRefunded,  Money balance, @UtcDateTimeConverter()  DateTime? expiresAt, @UtcDateTimeConverter()  DateTime createdAt,  List<BookingLine> lines,  List<BookingRefund> refunds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Booking() when $default != null:
return $default(_that.reference,_that.status,_that.paymentStatus,_that.fulfilmentStatus,_that.reviewed,_that.rejectionReason,_that.total,_that.amountPaid,_that.amountRefunded,_that.balance,_that.expiresAt,_that.createdAt,_that.lines,_that.refunds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String reference, @JsonKey(unknownEnumValue: BookingStatus.unknown)  BookingStatus status, @JsonKey(unknownEnumValue: BookingPaymentStatus.unknown)  BookingPaymentStatus paymentStatus, @JsonKey(unknownEnumValue: FulfilmentStatus.unknown)  FulfilmentStatus fulfilmentStatus,  bool reviewed,  String? rejectionReason,  Money total,  Money amountPaid,  Money amountRefunded,  Money balance, @UtcDateTimeConverter()  DateTime? expiresAt, @UtcDateTimeConverter()  DateTime createdAt,  List<BookingLine> lines,  List<BookingRefund> refunds)  $default,) {final _that = this;
switch (_that) {
case _Booking():
return $default(_that.reference,_that.status,_that.paymentStatus,_that.fulfilmentStatus,_that.reviewed,_that.rejectionReason,_that.total,_that.amountPaid,_that.amountRefunded,_that.balance,_that.expiresAt,_that.createdAt,_that.lines,_that.refunds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String reference, @JsonKey(unknownEnumValue: BookingStatus.unknown)  BookingStatus status, @JsonKey(unknownEnumValue: BookingPaymentStatus.unknown)  BookingPaymentStatus paymentStatus, @JsonKey(unknownEnumValue: FulfilmentStatus.unknown)  FulfilmentStatus fulfilmentStatus,  bool reviewed,  String? rejectionReason,  Money total,  Money amountPaid,  Money amountRefunded,  Money balance, @UtcDateTimeConverter()  DateTime? expiresAt, @UtcDateTimeConverter()  DateTime createdAt,  List<BookingLine> lines,  List<BookingRefund> refunds)?  $default,) {final _that = this;
switch (_that) {
case _Booking() when $default != null:
return $default(_that.reference,_that.status,_that.paymentStatus,_that.fulfilmentStatus,_that.reviewed,_that.rejectionReason,_that.total,_that.amountPaid,_that.amountRefunded,_that.balance,_that.expiresAt,_that.createdAt,_that.lines,_that.refunds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Booking extends Booking {
  const _Booking({required this.reference, @JsonKey(unknownEnumValue: BookingStatus.unknown) required this.status, @JsonKey(unknownEnumValue: BookingPaymentStatus.unknown) required this.paymentStatus, @JsonKey(unknownEnumValue: FulfilmentStatus.unknown) required this.fulfilmentStatus, this.reviewed = false, required this.rejectionReason, required this.total, required this.amountPaid, required this.amountRefunded, required this.balance, @UtcDateTimeConverter() required this.expiresAt, @UtcDateTimeConverter() required this.createdAt, required  List<BookingLine> lines,  List<BookingRefund> refunds = const <BookingRefund>[]}): _lines = lines,_refunds = refunds,super._();
  factory _Booking.fromJson(Map<String, dynamic> json) => _$BookingFromJson(json);

@override final  String reference;
@override@JsonKey(unknownEnumValue: BookingStatus.unknown) final  BookingStatus status;
@override@JsonKey(unknownEnumValue: BookingPaymentStatus.unknown) final  BookingPaymentStatus paymentStatus;
@override@JsonKey(unknownEnumValue: FulfilmentStatus.unknown) final  FulfilmentStatus fulfilmentStatus;
@override@JsonKey() final  bool reviewed;
@override final  String? rejectionReason;
@override final  Money total;
@override final  Money amountPaid;
@override final  Money amountRefunded;
@override final  Money balance;
@override@UtcDateTimeConverter() final  DateTime? expiresAt;
@override@UtcDateTimeConverter() final  DateTime createdAt;
 final  List<BookingLine> _lines;
@override List<BookingLine> get lines {
  if (_lines is EqualUnmodifiableListView) return _lines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lines);
}

 final  List<BookingRefund> _refunds;
@override@JsonKey() List<BookingRefund> get refunds {
  if (_refunds is EqualUnmodifiableListView) return _refunds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_refunds);
}


/// Create a copy of Booking
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingCopyWith<_Booking> get copyWith => __$BookingCopyWithImpl<_Booking>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BookingToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Booking&&(identical(other.reference, reference) || other.reference == reference)&&(identical(other.status, status) || other.status == status)&&(identical(other.paymentStatus, paymentStatus) || other.paymentStatus == paymentStatus)&&(identical(other.fulfilmentStatus, fulfilmentStatus) || other.fulfilmentStatus == fulfilmentStatus)&&(identical(other.reviewed, reviewed) || other.reviewed == reviewed)&&(identical(other.rejectionReason, rejectionReason) || other.rejectionReason == rejectionReason)&&(identical(other.total, total) || other.total == total)&&(identical(other.amountPaid, amountPaid) || other.amountPaid == amountPaid)&&(identical(other.amountRefunded, amountRefunded) || other.amountRefunded == amountRefunded)&&(identical(other.balance, balance) || other.balance == balance)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&const DeepCollectionEquality().equals(other.lines, _lines)&&const DeepCollectionEquality().equals(other.refunds, _refunds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,reference,status,paymentStatus,fulfilmentStatus,reviewed,rejectionReason,total,amountPaid,amountRefunded,balance,expiresAt,createdAt,const DeepCollectionEquality().hash(_lines),const DeepCollectionEquality().hash(_refunds));
}

@override
String toString() {
    return 'Booking(reference: $reference, status: $status, paymentStatus: $paymentStatus, fulfilmentStatus: $fulfilmentStatus, reviewed: $reviewed, rejectionReason: $rejectionReason, total: $total, amountPaid: $amountPaid, amountRefunded: $amountRefunded, balance: $balance, expiresAt: $expiresAt, createdAt: $createdAt, lines: $lines, refunds: $refunds)';
}


}

/// @nodoc
abstract mixin class _$BookingCopyWith<$Res> implements $BookingCopyWith<$Res> {
  factory _$BookingCopyWith(_Booking value, $Res Function(_Booking) _then) = __$BookingCopyWithImpl;
@override @useResult
$Res call({
 String reference,@JsonKey(unknownEnumValue: BookingStatus.unknown) BookingStatus status,@JsonKey(unknownEnumValue: BookingPaymentStatus.unknown) BookingPaymentStatus paymentStatus,@JsonKey(unknownEnumValue: FulfilmentStatus.unknown) FulfilmentStatus fulfilmentStatus, bool reviewed, String? rejectionReason, Money total, Money amountPaid, Money amountRefunded, Money balance,@UtcDateTimeConverter() DateTime? expiresAt,@UtcDateTimeConverter() DateTime createdAt, List<BookingLine> lines, List<BookingRefund> refunds
});


@override $MoneyCopyWith<$Res> get total;@override $MoneyCopyWith<$Res> get amountPaid;@override $MoneyCopyWith<$Res> get amountRefunded;@override $MoneyCopyWith<$Res> get balance;

}
/// @nodoc
class __$BookingCopyWithImpl<$Res>
    implements _$BookingCopyWith<$Res> {
  __$BookingCopyWithImpl(this._self, this._then);

  final _Booking _self;
  final $Res Function(_Booking) _then;

/// Create a copy of Booking
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? reference = null,Object? status = null,Object? paymentStatus = null,Object? fulfilmentStatus = null,Object? reviewed = null,Object? rejectionReason = freezed,Object? total = null,Object? amountPaid = null,Object? amountRefunded = null,Object? balance = null,Object? expiresAt = freezed,Object? createdAt = null,Object? lines = null,Object? refunds = null,}) {
  return _then(_Booking(
reference: null == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BookingStatus,paymentStatus: null == paymentStatus ? _self.paymentStatus : paymentStatus // ignore: cast_nullable_to_non_nullable
as BookingPaymentStatus,fulfilmentStatus: null == fulfilmentStatus ? _self.fulfilmentStatus : fulfilmentStatus // ignore: cast_nullable_to_non_nullable
as FulfilmentStatus,reviewed: null == reviewed ? _self.reviewed : reviewed // ignore: cast_nullable_to_non_nullable
as bool,rejectionReason: freezed == rejectionReason ? _self.rejectionReason : rejectionReason // ignore: cast_nullable_to_non_nullable
as String?,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as Money,amountPaid: null == amountPaid ? _self.amountPaid : amountPaid // ignore: cast_nullable_to_non_nullable
as Money,amountRefunded: null == amountRefunded ? _self.amountRefunded : amountRefunded // ignore: cast_nullable_to_non_nullable
as Money,balance: null == balance ? _self.balance : balance // ignore: cast_nullable_to_non_nullable
as Money,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,lines: null == lines ? _self._lines : lines // ignore: cast_nullable_to_non_nullable
as List<BookingLine>,refunds: null == refunds ? _self._refunds : refunds // ignore: cast_nullable_to_non_nullable
as List<BookingRefund>,
  ));
}

/// Create a copy of Booking
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get total {
  
  return $MoneyCopyWith<$Res>(_self.total, (value) {
    return _then(_self.copyWith(total: value));
  });
}/// Create a copy of Booking
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get amountPaid {
  
  return $MoneyCopyWith<$Res>(_self.amountPaid, (value) {
    return _then(_self.copyWith(amountPaid: value));
  });
}/// Create a copy of Booking
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get amountRefunded {
  
  return $MoneyCopyWith<$Res>(_self.amountRefunded, (value) {
    return _then(_self.copyWith(amountRefunded: value));
  });
}/// Create a copy of Booking
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get balance {
  
  return $MoneyCopyWith<$Res>(_self.balance, (value) {
    return _then(_self.copyWith(balance: value));
  });
}
}

// dart format on
