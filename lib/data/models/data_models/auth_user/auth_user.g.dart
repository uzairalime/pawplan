// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AuthUser _$AuthUserFromJson(Map<String, dynamic> json) => _AuthUser(
  user: User.fromJson(json['user'] as Map<String, dynamic>),
  tokens: json['tokens'] == null
      ? null
      : AuthTokens.fromJson(json['tokens'] as Map<String, dynamic>),
  twoFactorRequired: json['twoFactorRequired'] as bool? ?? false,
  twoFactorMethod: json['twoFactorMethod'] as String?,
  twoFactorChallengeId: json['twoFactorChallengeId'] as String?,
  twoFactorPhoneMasked: json['twoFactorPhoneMasked'] as String?,
  twoFactorSetupRequired: json['twoFactorSetupRequired'] as bool? ?? false,
);

Map<String, dynamic> _$AuthUserToJson(_AuthUser instance) => <String, dynamic>{
  'user': instance.user,
  'tokens': instance.tokens,
  'twoFactorRequired': instance.twoFactorRequired,
  'twoFactorMethod': instance.twoFactorMethod,
  'twoFactorChallengeId': instance.twoFactorChallengeId,
  'twoFactorPhoneMasked': instance.twoFactorPhoneMasked,
  'twoFactorSetupRequired': instance.twoFactorSetupRequired,
};
