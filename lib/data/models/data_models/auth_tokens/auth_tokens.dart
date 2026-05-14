import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_tokens.freezed.dart';

part 'auth_tokens.g.dart';

@freezed
abstract class RefreshTokenData with _$RefreshTokenData {
  const factory RefreshTokenData({required RefreshToken data}) = _RefreshTokenData;

  factory RefreshTokenData.fromJson(Map<String, dynamic> json) =>
      _$RefreshTokenDataFromJson(json);
}

@freezed
abstract class RefreshToken with _$RefreshToken {
  const factory RefreshToken({required AuthTokens tokens}) = _RefreshToken;

  factory RefreshToken.fromJson(Map<String, dynamic> json) =>
      _$RefreshTokenFromJson(json);
}

@freezed
abstract class AuthTokens with _$AuthTokens {
  const factory AuthTokens({
    required String accessToken,
    required String refreshToken,
    required String accessTokenExpiresAt,
    required String refreshTokenExpiresAt,
  }) = _AuthTokens;

  factory AuthTokens.fromJson(Map<String, dynamic> json) =>
      _$AuthTokensFromJson(json);
}
