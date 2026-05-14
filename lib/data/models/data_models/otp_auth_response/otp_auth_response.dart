import 'package:freezed_annotation/freezed_annotation.dart';

part 'otp_auth_response.freezed.dart';
part 'otp_auth_response.g.dart';

@freezed
abstract class OtpAuthResponse with _$OtpAuthResponse {
  const factory OtpAuthResponse({
    required OtpAuthUser user,
    required String token,
    @Default(false) bool isNewUser,
  }) = _OtpAuthResponse;

  factory OtpAuthResponse.fromJson(Map<String, dynamic> json) =>
      _$OtpAuthResponseFromJson(json);
}

@freezed
abstract class OtpAuthUser with _$OtpAuthUser {
  const factory OtpAuthUser({
    required String id,
    required String email,
    required String createdAt,
    required String updatedAt,
    String? profilePicture,
    String? dogName,
    int? dogAge,
    String? gender,
    String? bio,
    @Default(false) bool isFrozen,
    String? freezeReason,
    @Default(false) bool isBlocked,
    String? blockReason,
    String? breedId,
    @Default(false) bool isProfileCompleted,
    OtpAuthBreed? breed,
    @Default(<OtpAuthTrainingGoalLink>[]) List<OtpAuthTrainingGoalLink>
    trainingGoals,
  }) = _OtpAuthUser;

  factory OtpAuthUser.fromJson(Map<String, dynamic> json) =>
      _$OtpAuthUserFromJson(json);
}

@freezed
abstract class OtpAuthBreed with _$OtpAuthBreed {
  const factory OtpAuthBreed({
    required String id,
    required String title,
    required String createdAt,
    required String updatedAt,
    String? icon,
    String? shortDescription,
    bool? isActive,
  }) = _OtpAuthBreed;

  factory OtpAuthBreed.fromJson(Map<String, dynamic> json) =>
      _$OtpAuthBreedFromJson(json);
}

@freezed
abstract class OtpAuthTrainingGoalLink with _$OtpAuthTrainingGoalLink {
  const factory OtpAuthTrainingGoalLink({
    String? userId,
    String? trainingGoalId,
    OtpAuthTrainingGoal? trainingGoal,
  }) = _OtpAuthTrainingGoalLink;

  factory OtpAuthTrainingGoalLink.fromJson(Map<String, dynamic> json) =>
      _$OtpAuthTrainingGoalLinkFromJson(json);
}

@freezed
abstract class OtpAuthTrainingGoal with _$OtpAuthTrainingGoal {
  const factory OtpAuthTrainingGoal({
    required String id,
    required String title,
    required String createdAt,
    required String updatedAt,
    String? icon,
    String? shortDescription,
    bool? isActive,
  }) = _OtpAuthTrainingGoal;

  factory OtpAuthTrainingGoal.fromJson(Map<String, dynamic> json) =>
      _$OtpAuthTrainingGoalFromJson(json);
}
