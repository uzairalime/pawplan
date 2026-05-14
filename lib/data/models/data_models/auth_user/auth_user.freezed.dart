// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_user.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AuthUser {

 User get user; AuthTokens? get tokens; bool get twoFactorRequired; String? get twoFactorMethod; String? get twoFactorChallengeId; String? get twoFactorPhoneMasked; bool get twoFactorSetupRequired;
/// Create a copy of AuthUser
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthUserCopyWith<AuthUser> get copyWith => _$AuthUserCopyWithImpl<AuthUser>(this as AuthUser, _$identity);

  /// Serializes this AuthUser to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthUser&&(identical(other.user, user) || other.user == user)&&(identical(other.tokens, tokens) || other.tokens == tokens)&&(identical(other.twoFactorRequired, twoFactorRequired) || other.twoFactorRequired == twoFactorRequired)&&(identical(other.twoFactorMethod, twoFactorMethod) || other.twoFactorMethod == twoFactorMethod)&&(identical(other.twoFactorChallengeId, twoFactorChallengeId) || other.twoFactorChallengeId == twoFactorChallengeId)&&(identical(other.twoFactorPhoneMasked, twoFactorPhoneMasked) || other.twoFactorPhoneMasked == twoFactorPhoneMasked)&&(identical(other.twoFactorSetupRequired, twoFactorSetupRequired) || other.twoFactorSetupRequired == twoFactorSetupRequired));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,user,tokens,twoFactorRequired,twoFactorMethod,twoFactorChallengeId,twoFactorPhoneMasked,twoFactorSetupRequired);

@override
String toString() {
  return 'AuthUser(user: $user, tokens: $tokens, twoFactorRequired: $twoFactorRequired, twoFactorMethod: $twoFactorMethod, twoFactorChallengeId: $twoFactorChallengeId, twoFactorPhoneMasked: $twoFactorPhoneMasked, twoFactorSetupRequired: $twoFactorSetupRequired)';
}


}

/// @nodoc
abstract mixin class $AuthUserCopyWith<$Res>  {
  factory $AuthUserCopyWith(AuthUser value, $Res Function(AuthUser) _then) = _$AuthUserCopyWithImpl;
@useResult
$Res call({
 User user, AuthTokens? tokens, bool twoFactorRequired, String? twoFactorMethod, String? twoFactorChallengeId, String? twoFactorPhoneMasked, bool twoFactorSetupRequired
});


$UserCopyWith<$Res> get user;$AuthTokensCopyWith<$Res>? get tokens;

}
/// @nodoc
class _$AuthUserCopyWithImpl<$Res>
    implements $AuthUserCopyWith<$Res> {
  _$AuthUserCopyWithImpl(this._self, this._then);

  final AuthUser _self;
  final $Res Function(AuthUser) _then;

/// Create a copy of AuthUser
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? user = null,Object? tokens = freezed,Object? twoFactorRequired = null,Object? twoFactorMethod = freezed,Object? twoFactorChallengeId = freezed,Object? twoFactorPhoneMasked = freezed,Object? twoFactorSetupRequired = null,}) {
  return _then(_self.copyWith(
user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as User,tokens: freezed == tokens ? _self.tokens : tokens // ignore: cast_nullable_to_non_nullable
as AuthTokens?,twoFactorRequired: null == twoFactorRequired ? _self.twoFactorRequired : twoFactorRequired // ignore: cast_nullable_to_non_nullable
as bool,twoFactorMethod: freezed == twoFactorMethod ? _self.twoFactorMethod : twoFactorMethod // ignore: cast_nullable_to_non_nullable
as String?,twoFactorChallengeId: freezed == twoFactorChallengeId ? _self.twoFactorChallengeId : twoFactorChallengeId // ignore: cast_nullable_to_non_nullable
as String?,twoFactorPhoneMasked: freezed == twoFactorPhoneMasked ? _self.twoFactorPhoneMasked : twoFactorPhoneMasked // ignore: cast_nullable_to_non_nullable
as String?,twoFactorSetupRequired: null == twoFactorSetupRequired ? _self.twoFactorSetupRequired : twoFactorSetupRequired // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of AuthUser
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserCopyWith<$Res> get user {
  
  return $UserCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}/// Create a copy of AuthUser
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AuthTokensCopyWith<$Res>? get tokens {
    if (_self.tokens == null) {
    return null;
  }

  return $AuthTokensCopyWith<$Res>(_self.tokens!, (value) {
    return _then(_self.copyWith(tokens: value));
  });
}
}


/// Adds pattern-matching-related methods to [AuthUser].
extension AuthUserPatterns on AuthUser {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuthUser value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuthUser() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuthUser value)  $default,){
final _that = this;
switch (_that) {
case _AuthUser():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuthUser value)?  $default,){
final _that = this;
switch (_that) {
case _AuthUser() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( User user,  AuthTokens? tokens,  bool twoFactorRequired,  String? twoFactorMethod,  String? twoFactorChallengeId,  String? twoFactorPhoneMasked,  bool twoFactorSetupRequired)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuthUser() when $default != null:
return $default(_that.user,_that.tokens,_that.twoFactorRequired,_that.twoFactorMethod,_that.twoFactorChallengeId,_that.twoFactorPhoneMasked,_that.twoFactorSetupRequired);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( User user,  AuthTokens? tokens,  bool twoFactorRequired,  String? twoFactorMethod,  String? twoFactorChallengeId,  String? twoFactorPhoneMasked,  bool twoFactorSetupRequired)  $default,) {final _that = this;
switch (_that) {
case _AuthUser():
return $default(_that.user,_that.tokens,_that.twoFactorRequired,_that.twoFactorMethod,_that.twoFactorChallengeId,_that.twoFactorPhoneMasked,_that.twoFactorSetupRequired);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( User user,  AuthTokens? tokens,  bool twoFactorRequired,  String? twoFactorMethod,  String? twoFactorChallengeId,  String? twoFactorPhoneMasked,  bool twoFactorSetupRequired)?  $default,) {final _that = this;
switch (_that) {
case _AuthUser() when $default != null:
return $default(_that.user,_that.tokens,_that.twoFactorRequired,_that.twoFactorMethod,_that.twoFactorChallengeId,_that.twoFactorPhoneMasked,_that.twoFactorSetupRequired);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AuthUser implements AuthUser {
  const _AuthUser({required this.user, this.tokens, this.twoFactorRequired = false, this.twoFactorMethod, this.twoFactorChallengeId, this.twoFactorPhoneMasked, this.twoFactorSetupRequired = false});
  factory _AuthUser.fromJson(Map<String, dynamic> json) => _$AuthUserFromJson(json);

@override final  User user;
@override final  AuthTokens? tokens;
@override@JsonKey() final  bool twoFactorRequired;
@override final  String? twoFactorMethod;
@override final  String? twoFactorChallengeId;
@override final  String? twoFactorPhoneMasked;
@override@JsonKey() final  bool twoFactorSetupRequired;

/// Create a copy of AuthUser
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthUserCopyWith<_AuthUser> get copyWith => __$AuthUserCopyWithImpl<_AuthUser>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AuthUserToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthUser&&(identical(other.user, user) || other.user == user)&&(identical(other.tokens, tokens) || other.tokens == tokens)&&(identical(other.twoFactorRequired, twoFactorRequired) || other.twoFactorRequired == twoFactorRequired)&&(identical(other.twoFactorMethod, twoFactorMethod) || other.twoFactorMethod == twoFactorMethod)&&(identical(other.twoFactorChallengeId, twoFactorChallengeId) || other.twoFactorChallengeId == twoFactorChallengeId)&&(identical(other.twoFactorPhoneMasked, twoFactorPhoneMasked) || other.twoFactorPhoneMasked == twoFactorPhoneMasked)&&(identical(other.twoFactorSetupRequired, twoFactorSetupRequired) || other.twoFactorSetupRequired == twoFactorSetupRequired));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,user,tokens,twoFactorRequired,twoFactorMethod,twoFactorChallengeId,twoFactorPhoneMasked,twoFactorSetupRequired);

@override
String toString() {
  return 'AuthUser(user: $user, tokens: $tokens, twoFactorRequired: $twoFactorRequired, twoFactorMethod: $twoFactorMethod, twoFactorChallengeId: $twoFactorChallengeId, twoFactorPhoneMasked: $twoFactorPhoneMasked, twoFactorSetupRequired: $twoFactorSetupRequired)';
}


}

/// @nodoc
abstract mixin class _$AuthUserCopyWith<$Res> implements $AuthUserCopyWith<$Res> {
  factory _$AuthUserCopyWith(_AuthUser value, $Res Function(_AuthUser) _then) = __$AuthUserCopyWithImpl;
@override @useResult
$Res call({
 User user, AuthTokens? tokens, bool twoFactorRequired, String? twoFactorMethod, String? twoFactorChallengeId, String? twoFactorPhoneMasked, bool twoFactorSetupRequired
});


@override $UserCopyWith<$Res> get user;@override $AuthTokensCopyWith<$Res>? get tokens;

}
/// @nodoc
class __$AuthUserCopyWithImpl<$Res>
    implements _$AuthUserCopyWith<$Res> {
  __$AuthUserCopyWithImpl(this._self, this._then);

  final _AuthUser _self;
  final $Res Function(_AuthUser) _then;

/// Create a copy of AuthUser
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? user = null,Object? tokens = freezed,Object? twoFactorRequired = null,Object? twoFactorMethod = freezed,Object? twoFactorChallengeId = freezed,Object? twoFactorPhoneMasked = freezed,Object? twoFactorSetupRequired = null,}) {
  return _then(_AuthUser(
user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as User,tokens: freezed == tokens ? _self.tokens : tokens // ignore: cast_nullable_to_non_nullable
as AuthTokens?,twoFactorRequired: null == twoFactorRequired ? _self.twoFactorRequired : twoFactorRequired // ignore: cast_nullable_to_non_nullable
as bool,twoFactorMethod: freezed == twoFactorMethod ? _self.twoFactorMethod : twoFactorMethod // ignore: cast_nullable_to_non_nullable
as String?,twoFactorChallengeId: freezed == twoFactorChallengeId ? _self.twoFactorChallengeId : twoFactorChallengeId // ignore: cast_nullable_to_non_nullable
as String?,twoFactorPhoneMasked: freezed == twoFactorPhoneMasked ? _self.twoFactorPhoneMasked : twoFactorPhoneMasked // ignore: cast_nullable_to_non_nullable
as String?,twoFactorSetupRequired: null == twoFactorSetupRequired ? _self.twoFactorSetupRequired : twoFactorSetupRequired // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of AuthUser
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserCopyWith<$Res> get user {
  
  return $UserCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}/// Create a copy of AuthUser
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AuthTokensCopyWith<$Res>? get tokens {
    if (_self.tokens == null) {
    return null;
  }

  return $AuthTokensCopyWith<$Res>(_self.tokens!, (value) {
    return _then(_self.copyWith(tokens: value));
  });
}
}

// dart format on
