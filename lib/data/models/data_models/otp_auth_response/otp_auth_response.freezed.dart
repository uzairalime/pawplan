// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'otp_auth_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OtpAuthResponse {

 OtpAuthUser get user; String get token; bool get isNewUser;
/// Create a copy of OtpAuthResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OtpAuthResponseCopyWith<OtpAuthResponse> get copyWith => _$OtpAuthResponseCopyWithImpl<OtpAuthResponse>(this as OtpAuthResponse, _$identity);

  /// Serializes this OtpAuthResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OtpAuthResponse&&(identical(other.user, user) || other.user == user)&&(identical(other.token, token) || other.token == token)&&(identical(other.isNewUser, isNewUser) || other.isNewUser == isNewUser));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,user,token,isNewUser);

@override
String toString() {
  return 'OtpAuthResponse(user: $user, token: $token, isNewUser: $isNewUser)';
}


}

/// @nodoc
abstract mixin class $OtpAuthResponseCopyWith<$Res>  {
  factory $OtpAuthResponseCopyWith(OtpAuthResponse value, $Res Function(OtpAuthResponse) _then) = _$OtpAuthResponseCopyWithImpl;
@useResult
$Res call({
 OtpAuthUser user, String token, bool isNewUser
});


$OtpAuthUserCopyWith<$Res> get user;

}
/// @nodoc
class _$OtpAuthResponseCopyWithImpl<$Res>
    implements $OtpAuthResponseCopyWith<$Res> {
  _$OtpAuthResponseCopyWithImpl(this._self, this._then);

  final OtpAuthResponse _self;
  final $Res Function(OtpAuthResponse) _then;

/// Create a copy of OtpAuthResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? user = null,Object? token = null,Object? isNewUser = null,}) {
  return _then(_self.copyWith(
user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as OtpAuthUser,token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,isNewUser: null == isNewUser ? _self.isNewUser : isNewUser // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of OtpAuthResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OtpAuthUserCopyWith<$Res> get user {
  
  return $OtpAuthUserCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}


/// Adds pattern-matching-related methods to [OtpAuthResponse].
extension OtpAuthResponsePatterns on OtpAuthResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OtpAuthResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OtpAuthResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OtpAuthResponse value)  $default,){
final _that = this;
switch (_that) {
case _OtpAuthResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OtpAuthResponse value)?  $default,){
final _that = this;
switch (_that) {
case _OtpAuthResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( OtpAuthUser user,  String token,  bool isNewUser)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OtpAuthResponse() when $default != null:
return $default(_that.user,_that.token,_that.isNewUser);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( OtpAuthUser user,  String token,  bool isNewUser)  $default,) {final _that = this;
switch (_that) {
case _OtpAuthResponse():
return $default(_that.user,_that.token,_that.isNewUser);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( OtpAuthUser user,  String token,  bool isNewUser)?  $default,) {final _that = this;
switch (_that) {
case _OtpAuthResponse() when $default != null:
return $default(_that.user,_that.token,_that.isNewUser);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OtpAuthResponse implements OtpAuthResponse {
  const _OtpAuthResponse({required this.user, required this.token, this.isNewUser = false});
  factory _OtpAuthResponse.fromJson(Map<String, dynamic> json) => _$OtpAuthResponseFromJson(json);

@override final  OtpAuthUser user;
@override final  String token;
@override@JsonKey() final  bool isNewUser;

/// Create a copy of OtpAuthResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OtpAuthResponseCopyWith<_OtpAuthResponse> get copyWith => __$OtpAuthResponseCopyWithImpl<_OtpAuthResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OtpAuthResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OtpAuthResponse&&(identical(other.user, user) || other.user == user)&&(identical(other.token, token) || other.token == token)&&(identical(other.isNewUser, isNewUser) || other.isNewUser == isNewUser));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,user,token,isNewUser);

@override
String toString() {
  return 'OtpAuthResponse(user: $user, token: $token, isNewUser: $isNewUser)';
}


}

/// @nodoc
abstract mixin class _$OtpAuthResponseCopyWith<$Res> implements $OtpAuthResponseCopyWith<$Res> {
  factory _$OtpAuthResponseCopyWith(_OtpAuthResponse value, $Res Function(_OtpAuthResponse) _then) = __$OtpAuthResponseCopyWithImpl;
@override @useResult
$Res call({
 OtpAuthUser user, String token, bool isNewUser
});


@override $OtpAuthUserCopyWith<$Res> get user;

}
/// @nodoc
class __$OtpAuthResponseCopyWithImpl<$Res>
    implements _$OtpAuthResponseCopyWith<$Res> {
  __$OtpAuthResponseCopyWithImpl(this._self, this._then);

  final _OtpAuthResponse _self;
  final $Res Function(_OtpAuthResponse) _then;

/// Create a copy of OtpAuthResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? user = null,Object? token = null,Object? isNewUser = null,}) {
  return _then(_OtpAuthResponse(
user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as OtpAuthUser,token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,isNewUser: null == isNewUser ? _self.isNewUser : isNewUser // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of OtpAuthResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OtpAuthUserCopyWith<$Res> get user {
  
  return $OtpAuthUserCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}


/// @nodoc
mixin _$OtpAuthUser {

 String get id; String get email; String get createdAt; String get updatedAt; String? get profilePicture; String? get dogName; int? get dogAge; String? get gender; String? get bio; bool get isFrozen; String? get freezeReason; bool get isBlocked; String? get blockReason; String? get breedId; bool get isProfileCompleted; OtpAuthBreed? get breed; List<OtpAuthTrainingGoalLink> get trainingGoals;
/// Create a copy of OtpAuthUser
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OtpAuthUserCopyWith<OtpAuthUser> get copyWith => _$OtpAuthUserCopyWithImpl<OtpAuthUser>(this as OtpAuthUser, _$identity);

  /// Serializes this OtpAuthUser to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OtpAuthUser&&(identical(other.id, id) || other.id == id)&&(identical(other.email, email) || other.email == email)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.profilePicture, profilePicture) || other.profilePicture == profilePicture)&&(identical(other.dogName, dogName) || other.dogName == dogName)&&(identical(other.dogAge, dogAge) || other.dogAge == dogAge)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.bio, bio) || other.bio == bio)&&(identical(other.isFrozen, isFrozen) || other.isFrozen == isFrozen)&&(identical(other.freezeReason, freezeReason) || other.freezeReason == freezeReason)&&(identical(other.isBlocked, isBlocked) || other.isBlocked == isBlocked)&&(identical(other.blockReason, blockReason) || other.blockReason == blockReason)&&(identical(other.breedId, breedId) || other.breedId == breedId)&&(identical(other.isProfileCompleted, isProfileCompleted) || other.isProfileCompleted == isProfileCompleted)&&(identical(other.breed, breed) || other.breed == breed)&&const DeepCollectionEquality().equals(other.trainingGoals, trainingGoals));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,email,createdAt,updatedAt,profilePicture,dogName,dogAge,gender,bio,isFrozen,freezeReason,isBlocked,blockReason,breedId,isProfileCompleted,breed,const DeepCollectionEquality().hash(trainingGoals));

@override
String toString() {
  return 'OtpAuthUser(id: $id, email: $email, createdAt: $createdAt, updatedAt: $updatedAt, profilePicture: $profilePicture, dogName: $dogName, dogAge: $dogAge, gender: $gender, bio: $bio, isFrozen: $isFrozen, freezeReason: $freezeReason, isBlocked: $isBlocked, blockReason: $blockReason, breedId: $breedId, isProfileCompleted: $isProfileCompleted, breed: $breed, trainingGoals: $trainingGoals)';
}


}

/// @nodoc
abstract mixin class $OtpAuthUserCopyWith<$Res>  {
  factory $OtpAuthUserCopyWith(OtpAuthUser value, $Res Function(OtpAuthUser) _then) = _$OtpAuthUserCopyWithImpl;
@useResult
$Res call({
 String id, String email, String createdAt, String updatedAt, String? profilePicture, String? dogName, int? dogAge, String? gender, String? bio, bool isFrozen, String? freezeReason, bool isBlocked, String? blockReason, String? breedId, bool isProfileCompleted, OtpAuthBreed? breed, List<OtpAuthTrainingGoalLink> trainingGoals
});


$OtpAuthBreedCopyWith<$Res>? get breed;

}
/// @nodoc
class _$OtpAuthUserCopyWithImpl<$Res>
    implements $OtpAuthUserCopyWith<$Res> {
  _$OtpAuthUserCopyWithImpl(this._self, this._then);

  final OtpAuthUser _self;
  final $Res Function(OtpAuthUser) _then;

/// Create a copy of OtpAuthUser
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? email = null,Object? createdAt = null,Object? updatedAt = null,Object? profilePicture = freezed,Object? dogName = freezed,Object? dogAge = freezed,Object? gender = freezed,Object? bio = freezed,Object? isFrozen = null,Object? freezeReason = freezed,Object? isBlocked = null,Object? blockReason = freezed,Object? breedId = freezed,Object? isProfileCompleted = null,Object? breed = freezed,Object? trainingGoals = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String,profilePicture: freezed == profilePicture ? _self.profilePicture : profilePicture // ignore: cast_nullable_to_non_nullable
as String?,dogName: freezed == dogName ? _self.dogName : dogName // ignore: cast_nullable_to_non_nullable
as String?,dogAge: freezed == dogAge ? _self.dogAge : dogAge // ignore: cast_nullable_to_non_nullable
as int?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,isFrozen: null == isFrozen ? _self.isFrozen : isFrozen // ignore: cast_nullable_to_non_nullable
as bool,freezeReason: freezed == freezeReason ? _self.freezeReason : freezeReason // ignore: cast_nullable_to_non_nullable
as String?,isBlocked: null == isBlocked ? _self.isBlocked : isBlocked // ignore: cast_nullable_to_non_nullable
as bool,blockReason: freezed == blockReason ? _self.blockReason : blockReason // ignore: cast_nullable_to_non_nullable
as String?,breedId: freezed == breedId ? _self.breedId : breedId // ignore: cast_nullable_to_non_nullable
as String?,isProfileCompleted: null == isProfileCompleted ? _self.isProfileCompleted : isProfileCompleted // ignore: cast_nullable_to_non_nullable
as bool,breed: freezed == breed ? _self.breed : breed // ignore: cast_nullable_to_non_nullable
as OtpAuthBreed?,trainingGoals: null == trainingGoals ? _self.trainingGoals : trainingGoals // ignore: cast_nullable_to_non_nullable
as List<OtpAuthTrainingGoalLink>,
  ));
}
/// Create a copy of OtpAuthUser
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OtpAuthBreedCopyWith<$Res>? get breed {
    if (_self.breed == null) {
    return null;
  }

  return $OtpAuthBreedCopyWith<$Res>(_self.breed!, (value) {
    return _then(_self.copyWith(breed: value));
  });
}
}


/// Adds pattern-matching-related methods to [OtpAuthUser].
extension OtpAuthUserPatterns on OtpAuthUser {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OtpAuthUser value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OtpAuthUser() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OtpAuthUser value)  $default,){
final _that = this;
switch (_that) {
case _OtpAuthUser():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OtpAuthUser value)?  $default,){
final _that = this;
switch (_that) {
case _OtpAuthUser() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String email,  String createdAt,  String updatedAt,  String? profilePicture,  String? dogName,  int? dogAge,  String? gender,  String? bio,  bool isFrozen,  String? freezeReason,  bool isBlocked,  String? blockReason,  String? breedId,  bool isProfileCompleted,  OtpAuthBreed? breed,  List<OtpAuthTrainingGoalLink> trainingGoals)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OtpAuthUser() when $default != null:
return $default(_that.id,_that.email,_that.createdAt,_that.updatedAt,_that.profilePicture,_that.dogName,_that.dogAge,_that.gender,_that.bio,_that.isFrozen,_that.freezeReason,_that.isBlocked,_that.blockReason,_that.breedId,_that.isProfileCompleted,_that.breed,_that.trainingGoals);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String email,  String createdAt,  String updatedAt,  String? profilePicture,  String? dogName,  int? dogAge,  String? gender,  String? bio,  bool isFrozen,  String? freezeReason,  bool isBlocked,  String? blockReason,  String? breedId,  bool isProfileCompleted,  OtpAuthBreed? breed,  List<OtpAuthTrainingGoalLink> trainingGoals)  $default,) {final _that = this;
switch (_that) {
case _OtpAuthUser():
return $default(_that.id,_that.email,_that.createdAt,_that.updatedAt,_that.profilePicture,_that.dogName,_that.dogAge,_that.gender,_that.bio,_that.isFrozen,_that.freezeReason,_that.isBlocked,_that.blockReason,_that.breedId,_that.isProfileCompleted,_that.breed,_that.trainingGoals);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String email,  String createdAt,  String updatedAt,  String? profilePicture,  String? dogName,  int? dogAge,  String? gender,  String? bio,  bool isFrozen,  String? freezeReason,  bool isBlocked,  String? blockReason,  String? breedId,  bool isProfileCompleted,  OtpAuthBreed? breed,  List<OtpAuthTrainingGoalLink> trainingGoals)?  $default,) {final _that = this;
switch (_that) {
case _OtpAuthUser() when $default != null:
return $default(_that.id,_that.email,_that.createdAt,_that.updatedAt,_that.profilePicture,_that.dogName,_that.dogAge,_that.gender,_that.bio,_that.isFrozen,_that.freezeReason,_that.isBlocked,_that.blockReason,_that.breedId,_that.isProfileCompleted,_that.breed,_that.trainingGoals);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OtpAuthUser implements OtpAuthUser {
  const _OtpAuthUser({required this.id, required this.email, required this.createdAt, required this.updatedAt, this.profilePicture, this.dogName, this.dogAge, this.gender, this.bio, this.isFrozen = false, this.freezeReason, this.isBlocked = false, this.blockReason, this.breedId, this.isProfileCompleted = false, this.breed, final  List<OtpAuthTrainingGoalLink> trainingGoals = const <OtpAuthTrainingGoalLink>[]}): _trainingGoals = trainingGoals;
  factory _OtpAuthUser.fromJson(Map<String, dynamic> json) => _$OtpAuthUserFromJson(json);

@override final  String id;
@override final  String email;
@override final  String createdAt;
@override final  String updatedAt;
@override final  String? profilePicture;
@override final  String? dogName;
@override final  int? dogAge;
@override final  String? gender;
@override final  String? bio;
@override@JsonKey() final  bool isFrozen;
@override final  String? freezeReason;
@override@JsonKey() final  bool isBlocked;
@override final  String? blockReason;
@override final  String? breedId;
@override@JsonKey() final  bool isProfileCompleted;
@override final  OtpAuthBreed? breed;
 final  List<OtpAuthTrainingGoalLink> _trainingGoals;
@override@JsonKey() List<OtpAuthTrainingGoalLink> get trainingGoals {
  if (_trainingGoals is EqualUnmodifiableListView) return _trainingGoals;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_trainingGoals);
}


/// Create a copy of OtpAuthUser
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OtpAuthUserCopyWith<_OtpAuthUser> get copyWith => __$OtpAuthUserCopyWithImpl<_OtpAuthUser>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OtpAuthUserToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OtpAuthUser&&(identical(other.id, id) || other.id == id)&&(identical(other.email, email) || other.email == email)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.profilePicture, profilePicture) || other.profilePicture == profilePicture)&&(identical(other.dogName, dogName) || other.dogName == dogName)&&(identical(other.dogAge, dogAge) || other.dogAge == dogAge)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.bio, bio) || other.bio == bio)&&(identical(other.isFrozen, isFrozen) || other.isFrozen == isFrozen)&&(identical(other.freezeReason, freezeReason) || other.freezeReason == freezeReason)&&(identical(other.isBlocked, isBlocked) || other.isBlocked == isBlocked)&&(identical(other.blockReason, blockReason) || other.blockReason == blockReason)&&(identical(other.breedId, breedId) || other.breedId == breedId)&&(identical(other.isProfileCompleted, isProfileCompleted) || other.isProfileCompleted == isProfileCompleted)&&(identical(other.breed, breed) || other.breed == breed)&&const DeepCollectionEquality().equals(other._trainingGoals, _trainingGoals));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,email,createdAt,updatedAt,profilePicture,dogName,dogAge,gender,bio,isFrozen,freezeReason,isBlocked,blockReason,breedId,isProfileCompleted,breed,const DeepCollectionEquality().hash(_trainingGoals));

@override
String toString() {
  return 'OtpAuthUser(id: $id, email: $email, createdAt: $createdAt, updatedAt: $updatedAt, profilePicture: $profilePicture, dogName: $dogName, dogAge: $dogAge, gender: $gender, bio: $bio, isFrozen: $isFrozen, freezeReason: $freezeReason, isBlocked: $isBlocked, blockReason: $blockReason, breedId: $breedId, isProfileCompleted: $isProfileCompleted, breed: $breed, trainingGoals: $trainingGoals)';
}


}

/// @nodoc
abstract mixin class _$OtpAuthUserCopyWith<$Res> implements $OtpAuthUserCopyWith<$Res> {
  factory _$OtpAuthUserCopyWith(_OtpAuthUser value, $Res Function(_OtpAuthUser) _then) = __$OtpAuthUserCopyWithImpl;
@override @useResult
$Res call({
 String id, String email, String createdAt, String updatedAt, String? profilePicture, String? dogName, int? dogAge, String? gender, String? bio, bool isFrozen, String? freezeReason, bool isBlocked, String? blockReason, String? breedId, bool isProfileCompleted, OtpAuthBreed? breed, List<OtpAuthTrainingGoalLink> trainingGoals
});


@override $OtpAuthBreedCopyWith<$Res>? get breed;

}
/// @nodoc
class __$OtpAuthUserCopyWithImpl<$Res>
    implements _$OtpAuthUserCopyWith<$Res> {
  __$OtpAuthUserCopyWithImpl(this._self, this._then);

  final _OtpAuthUser _self;
  final $Res Function(_OtpAuthUser) _then;

/// Create a copy of OtpAuthUser
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? email = null,Object? createdAt = null,Object? updatedAt = null,Object? profilePicture = freezed,Object? dogName = freezed,Object? dogAge = freezed,Object? gender = freezed,Object? bio = freezed,Object? isFrozen = null,Object? freezeReason = freezed,Object? isBlocked = null,Object? blockReason = freezed,Object? breedId = freezed,Object? isProfileCompleted = null,Object? breed = freezed,Object? trainingGoals = null,}) {
  return _then(_OtpAuthUser(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String,profilePicture: freezed == profilePicture ? _self.profilePicture : profilePicture // ignore: cast_nullable_to_non_nullable
as String?,dogName: freezed == dogName ? _self.dogName : dogName // ignore: cast_nullable_to_non_nullable
as String?,dogAge: freezed == dogAge ? _self.dogAge : dogAge // ignore: cast_nullable_to_non_nullable
as int?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,isFrozen: null == isFrozen ? _self.isFrozen : isFrozen // ignore: cast_nullable_to_non_nullable
as bool,freezeReason: freezed == freezeReason ? _self.freezeReason : freezeReason // ignore: cast_nullable_to_non_nullable
as String?,isBlocked: null == isBlocked ? _self.isBlocked : isBlocked // ignore: cast_nullable_to_non_nullable
as bool,blockReason: freezed == blockReason ? _self.blockReason : blockReason // ignore: cast_nullable_to_non_nullable
as String?,breedId: freezed == breedId ? _self.breedId : breedId // ignore: cast_nullable_to_non_nullable
as String?,isProfileCompleted: null == isProfileCompleted ? _self.isProfileCompleted : isProfileCompleted // ignore: cast_nullable_to_non_nullable
as bool,breed: freezed == breed ? _self.breed : breed // ignore: cast_nullable_to_non_nullable
as OtpAuthBreed?,trainingGoals: null == trainingGoals ? _self._trainingGoals : trainingGoals // ignore: cast_nullable_to_non_nullable
as List<OtpAuthTrainingGoalLink>,
  ));
}

/// Create a copy of OtpAuthUser
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OtpAuthBreedCopyWith<$Res>? get breed {
    if (_self.breed == null) {
    return null;
  }

  return $OtpAuthBreedCopyWith<$Res>(_self.breed!, (value) {
    return _then(_self.copyWith(breed: value));
  });
}
}


/// @nodoc
mixin _$OtpAuthBreed {

 String get id; String get title; String get createdAt; String get updatedAt; String? get icon; String? get shortDescription; bool? get isActive;
/// Create a copy of OtpAuthBreed
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OtpAuthBreedCopyWith<OtpAuthBreed> get copyWith => _$OtpAuthBreedCopyWithImpl<OtpAuthBreed>(this as OtpAuthBreed, _$identity);

  /// Serializes this OtpAuthBreed to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OtpAuthBreed&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.shortDescription, shortDescription) || other.shortDescription == shortDescription)&&(identical(other.isActive, isActive) || other.isActive == isActive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,createdAt,updatedAt,icon,shortDescription,isActive);

@override
String toString() {
  return 'OtpAuthBreed(id: $id, title: $title, createdAt: $createdAt, updatedAt: $updatedAt, icon: $icon, shortDescription: $shortDescription, isActive: $isActive)';
}


}

/// @nodoc
abstract mixin class $OtpAuthBreedCopyWith<$Res>  {
  factory $OtpAuthBreedCopyWith(OtpAuthBreed value, $Res Function(OtpAuthBreed) _then) = _$OtpAuthBreedCopyWithImpl;
@useResult
$Res call({
 String id, String title, String createdAt, String updatedAt, String? icon, String? shortDescription, bool? isActive
});




}
/// @nodoc
class _$OtpAuthBreedCopyWithImpl<$Res>
    implements $OtpAuthBreedCopyWith<$Res> {
  _$OtpAuthBreedCopyWithImpl(this._self, this._then);

  final OtpAuthBreed _self;
  final $Res Function(OtpAuthBreed) _then;

/// Create a copy of OtpAuthBreed
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? createdAt = null,Object? updatedAt = null,Object? icon = freezed,Object? shortDescription = freezed,Object? isActive = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,shortDescription: freezed == shortDescription ? _self.shortDescription : shortDescription // ignore: cast_nullable_to_non_nullable
as String?,isActive: freezed == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [OtpAuthBreed].
extension OtpAuthBreedPatterns on OtpAuthBreed {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OtpAuthBreed value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OtpAuthBreed() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OtpAuthBreed value)  $default,){
final _that = this;
switch (_that) {
case _OtpAuthBreed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OtpAuthBreed value)?  $default,){
final _that = this;
switch (_that) {
case _OtpAuthBreed() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String createdAt,  String updatedAt,  String? icon,  String? shortDescription,  bool? isActive)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OtpAuthBreed() when $default != null:
return $default(_that.id,_that.title,_that.createdAt,_that.updatedAt,_that.icon,_that.shortDescription,_that.isActive);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String createdAt,  String updatedAt,  String? icon,  String? shortDescription,  bool? isActive)  $default,) {final _that = this;
switch (_that) {
case _OtpAuthBreed():
return $default(_that.id,_that.title,_that.createdAt,_that.updatedAt,_that.icon,_that.shortDescription,_that.isActive);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String createdAt,  String updatedAt,  String? icon,  String? shortDescription,  bool? isActive)?  $default,) {final _that = this;
switch (_that) {
case _OtpAuthBreed() when $default != null:
return $default(_that.id,_that.title,_that.createdAt,_that.updatedAt,_that.icon,_that.shortDescription,_that.isActive);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OtpAuthBreed implements OtpAuthBreed {
  const _OtpAuthBreed({required this.id, required this.title, required this.createdAt, required this.updatedAt, this.icon, this.shortDescription, this.isActive});
  factory _OtpAuthBreed.fromJson(Map<String, dynamic> json) => _$OtpAuthBreedFromJson(json);

@override final  String id;
@override final  String title;
@override final  String createdAt;
@override final  String updatedAt;
@override final  String? icon;
@override final  String? shortDescription;
@override final  bool? isActive;

/// Create a copy of OtpAuthBreed
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OtpAuthBreedCopyWith<_OtpAuthBreed> get copyWith => __$OtpAuthBreedCopyWithImpl<_OtpAuthBreed>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OtpAuthBreedToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OtpAuthBreed&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.shortDescription, shortDescription) || other.shortDescription == shortDescription)&&(identical(other.isActive, isActive) || other.isActive == isActive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,createdAt,updatedAt,icon,shortDescription,isActive);

@override
String toString() {
  return 'OtpAuthBreed(id: $id, title: $title, createdAt: $createdAt, updatedAt: $updatedAt, icon: $icon, shortDescription: $shortDescription, isActive: $isActive)';
}


}

/// @nodoc
abstract mixin class _$OtpAuthBreedCopyWith<$Res> implements $OtpAuthBreedCopyWith<$Res> {
  factory _$OtpAuthBreedCopyWith(_OtpAuthBreed value, $Res Function(_OtpAuthBreed) _then) = __$OtpAuthBreedCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String createdAt, String updatedAt, String? icon, String? shortDescription, bool? isActive
});




}
/// @nodoc
class __$OtpAuthBreedCopyWithImpl<$Res>
    implements _$OtpAuthBreedCopyWith<$Res> {
  __$OtpAuthBreedCopyWithImpl(this._self, this._then);

  final _OtpAuthBreed _self;
  final $Res Function(_OtpAuthBreed) _then;

/// Create a copy of OtpAuthBreed
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? createdAt = null,Object? updatedAt = null,Object? icon = freezed,Object? shortDescription = freezed,Object? isActive = freezed,}) {
  return _then(_OtpAuthBreed(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,shortDescription: freezed == shortDescription ? _self.shortDescription : shortDescription // ignore: cast_nullable_to_non_nullable
as String?,isActive: freezed == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}


/// @nodoc
mixin _$OtpAuthTrainingGoalLink {

 String? get userId; String? get trainingGoalId; OtpAuthTrainingGoal? get trainingGoal;
/// Create a copy of OtpAuthTrainingGoalLink
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OtpAuthTrainingGoalLinkCopyWith<OtpAuthTrainingGoalLink> get copyWith => _$OtpAuthTrainingGoalLinkCopyWithImpl<OtpAuthTrainingGoalLink>(this as OtpAuthTrainingGoalLink, _$identity);

  /// Serializes this OtpAuthTrainingGoalLink to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OtpAuthTrainingGoalLink&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.trainingGoalId, trainingGoalId) || other.trainingGoalId == trainingGoalId)&&(identical(other.trainingGoal, trainingGoal) || other.trainingGoal == trainingGoal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,userId,trainingGoalId,trainingGoal);

@override
String toString() {
  return 'OtpAuthTrainingGoalLink(userId: $userId, trainingGoalId: $trainingGoalId, trainingGoal: $trainingGoal)';
}


}

/// @nodoc
abstract mixin class $OtpAuthTrainingGoalLinkCopyWith<$Res>  {
  factory $OtpAuthTrainingGoalLinkCopyWith(OtpAuthTrainingGoalLink value, $Res Function(OtpAuthTrainingGoalLink) _then) = _$OtpAuthTrainingGoalLinkCopyWithImpl;
@useResult
$Res call({
 String? userId, String? trainingGoalId, OtpAuthTrainingGoal? trainingGoal
});


$OtpAuthTrainingGoalCopyWith<$Res>? get trainingGoal;

}
/// @nodoc
class _$OtpAuthTrainingGoalLinkCopyWithImpl<$Res>
    implements $OtpAuthTrainingGoalLinkCopyWith<$Res> {
  _$OtpAuthTrainingGoalLinkCopyWithImpl(this._self, this._then);

  final OtpAuthTrainingGoalLink _self;
  final $Res Function(OtpAuthTrainingGoalLink) _then;

/// Create a copy of OtpAuthTrainingGoalLink
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userId = freezed,Object? trainingGoalId = freezed,Object? trainingGoal = freezed,}) {
  return _then(_self.copyWith(
userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String?,trainingGoalId: freezed == trainingGoalId ? _self.trainingGoalId : trainingGoalId // ignore: cast_nullable_to_non_nullable
as String?,trainingGoal: freezed == trainingGoal ? _self.trainingGoal : trainingGoal // ignore: cast_nullable_to_non_nullable
as OtpAuthTrainingGoal?,
  ));
}
/// Create a copy of OtpAuthTrainingGoalLink
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OtpAuthTrainingGoalCopyWith<$Res>? get trainingGoal {
    if (_self.trainingGoal == null) {
    return null;
  }

  return $OtpAuthTrainingGoalCopyWith<$Res>(_self.trainingGoal!, (value) {
    return _then(_self.copyWith(trainingGoal: value));
  });
}
}


/// Adds pattern-matching-related methods to [OtpAuthTrainingGoalLink].
extension OtpAuthTrainingGoalLinkPatterns on OtpAuthTrainingGoalLink {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OtpAuthTrainingGoalLink value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OtpAuthTrainingGoalLink() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OtpAuthTrainingGoalLink value)  $default,){
final _that = this;
switch (_that) {
case _OtpAuthTrainingGoalLink():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OtpAuthTrainingGoalLink value)?  $default,){
final _that = this;
switch (_that) {
case _OtpAuthTrainingGoalLink() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? userId,  String? trainingGoalId,  OtpAuthTrainingGoal? trainingGoal)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OtpAuthTrainingGoalLink() when $default != null:
return $default(_that.userId,_that.trainingGoalId,_that.trainingGoal);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? userId,  String? trainingGoalId,  OtpAuthTrainingGoal? trainingGoal)  $default,) {final _that = this;
switch (_that) {
case _OtpAuthTrainingGoalLink():
return $default(_that.userId,_that.trainingGoalId,_that.trainingGoal);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? userId,  String? trainingGoalId,  OtpAuthTrainingGoal? trainingGoal)?  $default,) {final _that = this;
switch (_that) {
case _OtpAuthTrainingGoalLink() when $default != null:
return $default(_that.userId,_that.trainingGoalId,_that.trainingGoal);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OtpAuthTrainingGoalLink implements OtpAuthTrainingGoalLink {
  const _OtpAuthTrainingGoalLink({this.userId, this.trainingGoalId, this.trainingGoal});
  factory _OtpAuthTrainingGoalLink.fromJson(Map<String, dynamic> json) => _$OtpAuthTrainingGoalLinkFromJson(json);

@override final  String? userId;
@override final  String? trainingGoalId;
@override final  OtpAuthTrainingGoal? trainingGoal;

/// Create a copy of OtpAuthTrainingGoalLink
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OtpAuthTrainingGoalLinkCopyWith<_OtpAuthTrainingGoalLink> get copyWith => __$OtpAuthTrainingGoalLinkCopyWithImpl<_OtpAuthTrainingGoalLink>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OtpAuthTrainingGoalLinkToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OtpAuthTrainingGoalLink&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.trainingGoalId, trainingGoalId) || other.trainingGoalId == trainingGoalId)&&(identical(other.trainingGoal, trainingGoal) || other.trainingGoal == trainingGoal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,userId,trainingGoalId,trainingGoal);

@override
String toString() {
  return 'OtpAuthTrainingGoalLink(userId: $userId, trainingGoalId: $trainingGoalId, trainingGoal: $trainingGoal)';
}


}

/// @nodoc
abstract mixin class _$OtpAuthTrainingGoalLinkCopyWith<$Res> implements $OtpAuthTrainingGoalLinkCopyWith<$Res> {
  factory _$OtpAuthTrainingGoalLinkCopyWith(_OtpAuthTrainingGoalLink value, $Res Function(_OtpAuthTrainingGoalLink) _then) = __$OtpAuthTrainingGoalLinkCopyWithImpl;
@override @useResult
$Res call({
 String? userId, String? trainingGoalId, OtpAuthTrainingGoal? trainingGoal
});


@override $OtpAuthTrainingGoalCopyWith<$Res>? get trainingGoal;

}
/// @nodoc
class __$OtpAuthTrainingGoalLinkCopyWithImpl<$Res>
    implements _$OtpAuthTrainingGoalLinkCopyWith<$Res> {
  __$OtpAuthTrainingGoalLinkCopyWithImpl(this._self, this._then);

  final _OtpAuthTrainingGoalLink _self;
  final $Res Function(_OtpAuthTrainingGoalLink) _then;

/// Create a copy of OtpAuthTrainingGoalLink
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userId = freezed,Object? trainingGoalId = freezed,Object? trainingGoal = freezed,}) {
  return _then(_OtpAuthTrainingGoalLink(
userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String?,trainingGoalId: freezed == trainingGoalId ? _self.trainingGoalId : trainingGoalId // ignore: cast_nullable_to_non_nullable
as String?,trainingGoal: freezed == trainingGoal ? _self.trainingGoal : trainingGoal // ignore: cast_nullable_to_non_nullable
as OtpAuthTrainingGoal?,
  ));
}

/// Create a copy of OtpAuthTrainingGoalLink
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OtpAuthTrainingGoalCopyWith<$Res>? get trainingGoal {
    if (_self.trainingGoal == null) {
    return null;
  }

  return $OtpAuthTrainingGoalCopyWith<$Res>(_self.trainingGoal!, (value) {
    return _then(_self.copyWith(trainingGoal: value));
  });
}
}


/// @nodoc
mixin _$OtpAuthTrainingGoal {

 String get id; String get title; String get createdAt; String get updatedAt; String? get icon; String? get shortDescription; bool? get isActive;
/// Create a copy of OtpAuthTrainingGoal
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OtpAuthTrainingGoalCopyWith<OtpAuthTrainingGoal> get copyWith => _$OtpAuthTrainingGoalCopyWithImpl<OtpAuthTrainingGoal>(this as OtpAuthTrainingGoal, _$identity);

  /// Serializes this OtpAuthTrainingGoal to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OtpAuthTrainingGoal&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.shortDescription, shortDescription) || other.shortDescription == shortDescription)&&(identical(other.isActive, isActive) || other.isActive == isActive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,createdAt,updatedAt,icon,shortDescription,isActive);

@override
String toString() {
  return 'OtpAuthTrainingGoal(id: $id, title: $title, createdAt: $createdAt, updatedAt: $updatedAt, icon: $icon, shortDescription: $shortDescription, isActive: $isActive)';
}


}

/// @nodoc
abstract mixin class $OtpAuthTrainingGoalCopyWith<$Res>  {
  factory $OtpAuthTrainingGoalCopyWith(OtpAuthTrainingGoal value, $Res Function(OtpAuthTrainingGoal) _then) = _$OtpAuthTrainingGoalCopyWithImpl;
@useResult
$Res call({
 String id, String title, String createdAt, String updatedAt, String? icon, String? shortDescription, bool? isActive
});




}
/// @nodoc
class _$OtpAuthTrainingGoalCopyWithImpl<$Res>
    implements $OtpAuthTrainingGoalCopyWith<$Res> {
  _$OtpAuthTrainingGoalCopyWithImpl(this._self, this._then);

  final OtpAuthTrainingGoal _self;
  final $Res Function(OtpAuthTrainingGoal) _then;

/// Create a copy of OtpAuthTrainingGoal
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? createdAt = null,Object? updatedAt = null,Object? icon = freezed,Object? shortDescription = freezed,Object? isActive = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,shortDescription: freezed == shortDescription ? _self.shortDescription : shortDescription // ignore: cast_nullable_to_non_nullable
as String?,isActive: freezed == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [OtpAuthTrainingGoal].
extension OtpAuthTrainingGoalPatterns on OtpAuthTrainingGoal {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OtpAuthTrainingGoal value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OtpAuthTrainingGoal() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OtpAuthTrainingGoal value)  $default,){
final _that = this;
switch (_that) {
case _OtpAuthTrainingGoal():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OtpAuthTrainingGoal value)?  $default,){
final _that = this;
switch (_that) {
case _OtpAuthTrainingGoal() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String createdAt,  String updatedAt,  String? icon,  String? shortDescription,  bool? isActive)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OtpAuthTrainingGoal() when $default != null:
return $default(_that.id,_that.title,_that.createdAt,_that.updatedAt,_that.icon,_that.shortDescription,_that.isActive);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String createdAt,  String updatedAt,  String? icon,  String? shortDescription,  bool? isActive)  $default,) {final _that = this;
switch (_that) {
case _OtpAuthTrainingGoal():
return $default(_that.id,_that.title,_that.createdAt,_that.updatedAt,_that.icon,_that.shortDescription,_that.isActive);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String createdAt,  String updatedAt,  String? icon,  String? shortDescription,  bool? isActive)?  $default,) {final _that = this;
switch (_that) {
case _OtpAuthTrainingGoal() when $default != null:
return $default(_that.id,_that.title,_that.createdAt,_that.updatedAt,_that.icon,_that.shortDescription,_that.isActive);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OtpAuthTrainingGoal implements OtpAuthTrainingGoal {
  const _OtpAuthTrainingGoal({required this.id, required this.title, required this.createdAt, required this.updatedAt, this.icon, this.shortDescription, this.isActive});
  factory _OtpAuthTrainingGoal.fromJson(Map<String, dynamic> json) => _$OtpAuthTrainingGoalFromJson(json);

@override final  String id;
@override final  String title;
@override final  String createdAt;
@override final  String updatedAt;
@override final  String? icon;
@override final  String? shortDescription;
@override final  bool? isActive;

/// Create a copy of OtpAuthTrainingGoal
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OtpAuthTrainingGoalCopyWith<_OtpAuthTrainingGoal> get copyWith => __$OtpAuthTrainingGoalCopyWithImpl<_OtpAuthTrainingGoal>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OtpAuthTrainingGoalToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OtpAuthTrainingGoal&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.shortDescription, shortDescription) || other.shortDescription == shortDescription)&&(identical(other.isActive, isActive) || other.isActive == isActive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,createdAt,updatedAt,icon,shortDescription,isActive);

@override
String toString() {
  return 'OtpAuthTrainingGoal(id: $id, title: $title, createdAt: $createdAt, updatedAt: $updatedAt, icon: $icon, shortDescription: $shortDescription, isActive: $isActive)';
}


}

/// @nodoc
abstract mixin class _$OtpAuthTrainingGoalCopyWith<$Res> implements $OtpAuthTrainingGoalCopyWith<$Res> {
  factory _$OtpAuthTrainingGoalCopyWith(_OtpAuthTrainingGoal value, $Res Function(_OtpAuthTrainingGoal) _then) = __$OtpAuthTrainingGoalCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String createdAt, String updatedAt, String? icon, String? shortDescription, bool? isActive
});




}
/// @nodoc
class __$OtpAuthTrainingGoalCopyWithImpl<$Res>
    implements _$OtpAuthTrainingGoalCopyWith<$Res> {
  __$OtpAuthTrainingGoalCopyWithImpl(this._self, this._then);

  final _OtpAuthTrainingGoal _self;
  final $Res Function(_OtpAuthTrainingGoal) _then;

/// Create a copy of OtpAuthTrainingGoal
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? createdAt = null,Object? updatedAt = null,Object? icon = freezed,Object? shortDescription = freezed,Object? isActive = freezed,}) {
  return _then(_OtpAuthTrainingGoal(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,shortDescription: freezed == shortDescription ? _self.shortDescription : shortDescription // ignore: cast_nullable_to_non_nullable
as String?,isActive: freezed == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}

// dart format on
