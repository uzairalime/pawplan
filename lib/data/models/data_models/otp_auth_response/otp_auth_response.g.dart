// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'otp_auth_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OtpAuthResponse _$OtpAuthResponseFromJson(Map<String, dynamic> json) =>
    _OtpAuthResponse(
      user: OtpAuthUser.fromJson(json['user'] as Map<String, dynamic>),
      token: json['token'] as String,
      isNewUser: json['isNewUser'] as bool? ?? false,
    );

Map<String, dynamic> _$OtpAuthResponseToJson(_OtpAuthResponse instance) =>
    <String, dynamic>{
      'user': instance.user,
      'token': instance.token,
      'isNewUser': instance.isNewUser,
    };

_OtpAuthUser _$OtpAuthUserFromJson(Map<String, dynamic> json) => _OtpAuthUser(
  id: json['id'] as String,
  email: json['email'] as String,
  createdAt: json['createdAt'] as String,
  updatedAt: json['updatedAt'] as String,
  profilePicture: json['profilePicture'] as String?,
  dogName: json['dogName'] as String?,
  dogAge: (json['dogAge'] as num?)?.toInt(),
  gender: json['gender'] as String?,
  bio: json['bio'] as String?,
  isFrozen: json['isFrozen'] as bool? ?? false,
  freezeReason: json['freezeReason'] as String?,
  isBlocked: json['isBlocked'] as bool? ?? false,
  blockReason: json['blockReason'] as String?,
  breedId: json['breedId'] as String?,
  isProfileCompleted: json['isProfileCompleted'] as bool? ?? false,
  breed: json['breed'] == null
      ? null
      : OtpAuthBreed.fromJson(json['breed'] as Map<String, dynamic>),
  trainingGoals:
      (json['trainingGoals'] as List<dynamic>?)
          ?.map(
            (e) => OtpAuthTrainingGoalLink.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const <OtpAuthTrainingGoalLink>[],
);

Map<String, dynamic> _$OtpAuthUserToJson(_OtpAuthUser instance) =>
    <String, dynamic>{
      'id': instance.id,
      'email': instance.email,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
      'profilePicture': instance.profilePicture,
      'dogName': instance.dogName,
      'dogAge': instance.dogAge,
      'gender': instance.gender,
      'bio': instance.bio,
      'isFrozen': instance.isFrozen,
      'freezeReason': instance.freezeReason,
      'isBlocked': instance.isBlocked,
      'blockReason': instance.blockReason,
      'breedId': instance.breedId,
      'isProfileCompleted': instance.isProfileCompleted,
      'breed': instance.breed,
      'trainingGoals': instance.trainingGoals,
    };

_OtpAuthBreed _$OtpAuthBreedFromJson(Map<String, dynamic> json) =>
    _OtpAuthBreed(
      id: json['id'] as String,
      title: json['title'] as String,
      createdAt: json['createdAt'] as String,
      updatedAt: json['updatedAt'] as String,
      icon: json['icon'] as String?,
      shortDescription: json['shortDescription'] as String?,
      isActive: json['isActive'] as bool?,
    );

Map<String, dynamic> _$OtpAuthBreedToJson(_OtpAuthBreed instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
      'icon': instance.icon,
      'shortDescription': instance.shortDescription,
      'isActive': instance.isActive,
    };

_OtpAuthTrainingGoalLink _$OtpAuthTrainingGoalLinkFromJson(
  Map<String, dynamic> json,
) => _OtpAuthTrainingGoalLink(
  userId: json['userId'] as String?,
  trainingGoalId: json['trainingGoalId'] as String?,
  trainingGoal: json['trainingGoal'] == null
      ? null
      : OtpAuthTrainingGoal.fromJson(
          json['trainingGoal'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$OtpAuthTrainingGoalLinkToJson(
  _OtpAuthTrainingGoalLink instance,
) => <String, dynamic>{
  'userId': instance.userId,
  'trainingGoalId': instance.trainingGoalId,
  'trainingGoal': instance.trainingGoal,
};

_OtpAuthTrainingGoal _$OtpAuthTrainingGoalFromJson(Map<String, dynamic> json) =>
    _OtpAuthTrainingGoal(
      id: json['id'] as String,
      title: json['title'] as String,
      createdAt: json['createdAt'] as String,
      updatedAt: json['updatedAt'] as String,
      icon: json['icon'] as String?,
      shortDescription: json['shortDescription'] as String?,
      isActive: json['isActive'] as bool?,
    );

Map<String, dynamic> _$OtpAuthTrainingGoalToJson(
  _OtpAuthTrainingGoal instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'createdAt': instance.createdAt,
  'updatedAt': instance.updatedAt,
  'icon': instance.icon,
  'shortDescription': instance.shortDescription,
  'isActive': instance.isActive,
};
