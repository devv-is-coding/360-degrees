// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'agent_chat.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AgentChat {

 String get id;@JsonKey(unknownEnumValue: ChatStatus.unknown) ChatStatus get status; String get firestorePath; String get openingMessage;/// The first name of who took it; null until then.
@JsonKey(name: 'accepted_by', fromJson: _firstName) String? get agentName;@UtcDateTimeConverter() DateTime get createdAt;
/// Create a copy of AgentChat
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AgentChatCopyWith<AgentChat> get copyWith => _$AgentChatCopyWithImpl<AgentChat>(this as AgentChat, _$identity);

  /// Serializes this AgentChat to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AgentChat;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AgentChat&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.firestorePath, _this.firestorePath) || other.firestorePath == _this.firestorePath)&&(identical(other.openingMessage, _this.openingMessage) || other.openingMessage == _this.openingMessage)&&(identical(other.agentName, _this.agentName) || other.agentName == _this.agentName)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AgentChat;
  return Object.hash(runtimeType,_this.id,_this.status,_this.firestorePath,_this.openingMessage,_this.agentName,_this.createdAt);
}

@override
String toString() {
  final _this = this as AgentChat;
  return 'AgentChat(id: ${_this.id}, status: ${_this.status}, firestorePath: ${_this.firestorePath}, openingMessage: ${_this.openingMessage}, agentName: ${_this.agentName}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $AgentChatCopyWith<$Res>  {
  factory $AgentChatCopyWith(AgentChat value, $Res Function(AgentChat) _then) = _$AgentChatCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(unknownEnumValue: ChatStatus.unknown) ChatStatus status, String firestorePath, String openingMessage,@JsonKey(name: 'accepted_by', fromJson: _firstName) String? agentName,@UtcDateTimeConverter() DateTime createdAt
});




}
/// @nodoc
class _$AgentChatCopyWithImpl<$Res>
    implements $AgentChatCopyWith<$Res> {
  _$AgentChatCopyWithImpl(this._self, this._then);

  final AgentChat _self;
  final $Res Function(AgentChat) _then;

/// Create a copy of AgentChat
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? status = null,Object? firestorePath = null,Object? openingMessage = null,Object? agentName = freezed,Object? createdAt = null,}) {
  return _then(AgentChat(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ChatStatus,firestorePath: null == firestorePath ? _self.firestorePath : firestorePath // ignore: cast_nullable_to_non_nullable
as String,openingMessage: null == openingMessage ? _self.openingMessage : openingMessage // ignore: cast_nullable_to_non_nullable
as String,agentName: freezed == agentName ? _self.agentName : agentName // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [AgentChat].
extension AgentChatPatterns on AgentChat {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AgentChat value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AgentChat() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AgentChat value)  $default,){
final _that = this;
switch (_that) {
case _AgentChat():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AgentChat value)?  $default,){
final _that = this;
switch (_that) {
case _AgentChat() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(unknownEnumValue: ChatStatus.unknown)  ChatStatus status,  String firestorePath,  String openingMessage, @JsonKey(name: 'accepted_by', fromJson: _firstName)  String? agentName, @UtcDateTimeConverter()  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AgentChat() when $default != null:
return $default(_that.id,_that.status,_that.firestorePath,_that.openingMessage,_that.agentName,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(unknownEnumValue: ChatStatus.unknown)  ChatStatus status,  String firestorePath,  String openingMessage, @JsonKey(name: 'accepted_by', fromJson: _firstName)  String? agentName, @UtcDateTimeConverter()  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _AgentChat():
return $default(_that.id,_that.status,_that.firestorePath,_that.openingMessage,_that.agentName,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(unknownEnumValue: ChatStatus.unknown)  ChatStatus status,  String firestorePath,  String openingMessage, @JsonKey(name: 'accepted_by', fromJson: _firstName)  String? agentName, @UtcDateTimeConverter()  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _AgentChat() when $default != null:
return $default(_that.id,_that.status,_that.firestorePath,_that.openingMessage,_that.agentName,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AgentChat extends AgentChat {
  const _AgentChat({required this.id, @JsonKey(unknownEnumValue: ChatStatus.unknown) required this.status, required this.firestorePath, required this.openingMessage, @JsonKey(name: 'accepted_by', fromJson: _firstName) required this.agentName, @UtcDateTimeConverter() required this.createdAt}): super._();
  factory _AgentChat.fromJson(Map<String, dynamic> json) => _$AgentChatFromJson(json);

@override final  String id;
@override@JsonKey(unknownEnumValue: ChatStatus.unknown) final  ChatStatus status;
@override final  String firestorePath;
@override final  String openingMessage;
/// The first name of who took it; null until then.
@override@JsonKey(name: 'accepted_by', fromJson: _firstName) final  String? agentName;
@override@UtcDateTimeConverter() final  DateTime createdAt;

/// Create a copy of AgentChat
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AgentChatCopyWith<_AgentChat> get copyWith => __$AgentChatCopyWithImpl<_AgentChat>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AgentChatToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AgentChat&&(identical(other.id, id) || other.id == id)&&(identical(other.status, status) || other.status == status)&&(identical(other.firestorePath, firestorePath) || other.firestorePath == firestorePath)&&(identical(other.openingMessage, openingMessage) || other.openingMessage == openingMessage)&&(identical(other.agentName, agentName) || other.agentName == agentName)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,status,firestorePath,openingMessage,agentName,createdAt);
}

@override
String toString() {
    return 'AgentChat(id: $id, status: $status, firestorePath: $firestorePath, openingMessage: $openingMessage, agentName: $agentName, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$AgentChatCopyWith<$Res> implements $AgentChatCopyWith<$Res> {
  factory _$AgentChatCopyWith(_AgentChat value, $Res Function(_AgentChat) _then) = __$AgentChatCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(unknownEnumValue: ChatStatus.unknown) ChatStatus status, String firestorePath, String openingMessage,@JsonKey(name: 'accepted_by', fromJson: _firstName) String? agentName,@UtcDateTimeConverter() DateTime createdAt
});




}
/// @nodoc
class __$AgentChatCopyWithImpl<$Res>
    implements _$AgentChatCopyWith<$Res> {
  __$AgentChatCopyWithImpl(this._self, this._then);

  final _AgentChat _self;
  final $Res Function(_AgentChat) _then;

/// Create a copy of AgentChat
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? status = null,Object? firestorePath = null,Object? openingMessage = null,Object? agentName = freezed,Object? createdAt = null,}) {
  return _then(_AgentChat(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ChatStatus,firestorePath: null == firestorePath ? _self.firestorePath : firestorePath // ignore: cast_nullable_to_non_nullable
as String,openingMessage: null == openingMessage ? _self.openingMessage : openingMessage // ignore: cast_nullable_to_non_nullable
as String,agentName: freezed == agentName ? _self.agentName : agentName // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
