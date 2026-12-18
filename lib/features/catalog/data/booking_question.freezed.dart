// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'booking_question.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BookingQuestion {

 int get id; String get label;@JsonKey(unknownEnumValue: BookingQuestionType.unknown) BookingQuestionType get type; bool get required; List<String> get choices;
/// Create a copy of BookingQuestion
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingQuestionCopyWith<BookingQuestion> get copyWith => _$BookingQuestionCopyWithImpl<BookingQuestion>(this as BookingQuestion, _$identity);

  /// Serializes this BookingQuestion to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BookingQuestion;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingQuestion&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.required, _this.required) || other.required == _this.required)&&const DeepCollectionEquality().equals(other.choices, _this.choices));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BookingQuestion;
  return Object.hash(runtimeType,_this.id,_this.label,_this.type,_this.required,const DeepCollectionEquality().hash(_this.choices));
}

@override
String toString() {
  final _this = this as BookingQuestion;
  return 'BookingQuestion(id: ${_this.id}, label: ${_this.label}, type: ${_this.type}, required: ${_this.required}, choices: ${_this.choices})';
}


}

/// @nodoc
abstract mixin class $BookingQuestionCopyWith<$Res>  {
  factory $BookingQuestionCopyWith(BookingQuestion value, $Res Function(BookingQuestion) _then) = _$BookingQuestionCopyWithImpl;
@useResult
$Res call({
 int id, String label,@JsonKey(unknownEnumValue: BookingQuestionType.unknown) BookingQuestionType type, bool required, List<String> choices
});




}
/// @nodoc
class _$BookingQuestionCopyWithImpl<$Res>
    implements $BookingQuestionCopyWith<$Res> {
  _$BookingQuestionCopyWithImpl(this._self, this._then);

  final BookingQuestion _self;
  final $Res Function(BookingQuestion) _then;

/// Create a copy of BookingQuestion
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? label = null,Object? type = null,Object? required = null,Object? choices = null,}) {
  return _then(BookingQuestion(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as BookingQuestionType,required: null == required ? _self.required : required // ignore: cast_nullable_to_non_nullable
as bool,choices: null == choices ? _self.choices : choices // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [BookingQuestion].
extension BookingQuestionPatterns on BookingQuestion {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookingQuestion value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookingQuestion() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookingQuestion value)  $default,){
final _that = this;
switch (_that) {
case _BookingQuestion():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookingQuestion value)?  $default,){
final _that = this;
switch (_that) {
case _BookingQuestion() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String label, @JsonKey(unknownEnumValue: BookingQuestionType.unknown)  BookingQuestionType type,  bool required,  List<String> choices)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookingQuestion() when $default != null:
return $default(_that.id,_that.label,_that.type,_that.required,_that.choices);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String label, @JsonKey(unknownEnumValue: BookingQuestionType.unknown)  BookingQuestionType type,  bool required,  List<String> choices)  $default,) {final _that = this;
switch (_that) {
case _BookingQuestion():
return $default(_that.id,_that.label,_that.type,_that.required,_that.choices);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String label, @JsonKey(unknownEnumValue: BookingQuestionType.unknown)  BookingQuestionType type,  bool required,  List<String> choices)?  $default,) {final _that = this;
switch (_that) {
case _BookingQuestion() when $default != null:
return $default(_that.id,_that.label,_that.type,_that.required,_that.choices);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BookingQuestion implements BookingQuestion {
  const _BookingQuestion({required this.id, required this.label, @JsonKey(unknownEnumValue: BookingQuestionType.unknown) required this.type, required this.required,  List<String> choices = const <String>[]}): _choices = choices;
  factory _BookingQuestion.fromJson(Map<String, dynamic> json) => _$BookingQuestionFromJson(json);

@override final  int id;
@override final  String label;
@override@JsonKey(unknownEnumValue: BookingQuestionType.unknown) final  BookingQuestionType type;
@override final  bool required;
 final  List<String> _choices;
@override@JsonKey() List<String> get choices {
  if (_choices is EqualUnmodifiableListView) return _choices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_choices);
}


/// Create a copy of BookingQuestion
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingQuestionCopyWith<_BookingQuestion> get copyWith => __$BookingQuestionCopyWithImpl<_BookingQuestion>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BookingQuestionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookingQuestion&&(identical(other.id, id) || other.id == id)&&(identical(other.label, label) || other.label == label)&&(identical(other.type, type) || other.type == type)&&(identical(other.required, required) || other.required == required)&&const DeepCollectionEquality().equals(other.choices, _choices));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,label,type,required,const DeepCollectionEquality().hash(_choices));
}

@override
String toString() {
    return 'BookingQuestion(id: $id, label: $label, type: $type, required: $required, choices: $choices)';
}


}

/// @nodoc
abstract mixin class _$BookingQuestionCopyWith<$Res> implements $BookingQuestionCopyWith<$Res> {
  factory _$BookingQuestionCopyWith(_BookingQuestion value, $Res Function(_BookingQuestion) _then) = __$BookingQuestionCopyWithImpl;
@override @useResult
$Res call({
 int id, String label,@JsonKey(unknownEnumValue: BookingQuestionType.unknown) BookingQuestionType type, bool required, List<String> choices
});




}
/// @nodoc
class __$BookingQuestionCopyWithImpl<$Res>
    implements _$BookingQuestionCopyWith<$Res> {
  __$BookingQuestionCopyWithImpl(this._self, this._then);

  final _BookingQuestion _self;
  final $Res Function(_BookingQuestion) _then;

/// Create a copy of BookingQuestion
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? label = null,Object? type = null,Object? required = null,Object? choices = null,}) {
  return _then(_BookingQuestion(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as BookingQuestionType,required: null == required ? _self.required : required // ignore: cast_nullable_to_non_nullable
as bool,choices: null == choices ? _self._choices : choices // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
