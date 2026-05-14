import 'package:pawplan/data/models/data_models/auth_tokens/auth_tokens.dart';
import 'package:pawplan/data/models/data_models/user/user.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_user.freezed.dart';

part 'auth_user.g.dart';

@freezed
abstract class AuthUser with _$AuthUser {
  const factory AuthUser({
    required User user,
    AuthTokens? tokens,
    @Default(false) bool twoFactorRequired,
    String? twoFactorMethod,
    String? twoFactorChallengeId,
    String? twoFactorPhoneMasked,
    @Default(false) bool twoFactorSetupRequired,
  }) = _AuthUser;

  factory AuthUser.fromJson(Map<String, dynamic> json) =>
      _$AuthUserFromJson(json);
}
