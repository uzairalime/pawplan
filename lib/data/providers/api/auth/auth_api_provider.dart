import 'dart:developer';

import 'package:pawplan/core/app_endpoints/app_endpoints.dart';
import 'package:pawplan/core/enums/enums.dart';
import 'package:pawplan/data/models/data_models/api_response/api_response.dart';
import 'package:pawplan/data/models/data_models/auth_user/auth_user.dart';
import 'package:pawplan/data/models/data_models/invite_validation/invite_validation.dart';
import 'package:pawplan/data/models/data_models/otp_auth_response/otp_auth_response.dart';
import 'package:pawplan/data/models/data_models/user/user.dart';
import 'package:pawplan/data/providers/api/base/base_api_provider.dart';
import 'package:pawplan/data/store/key_value_storage.dart';

class AuthApiProvider extends BaseApiProvider {
  AuthApiProvider._internal();

  static final AuthApiProvider _instance = AuthApiProvider._internal();

  factory AuthApiProvider() => _instance;

  final KeyValueStorage keyValueStorage = KeyValueStorage();

  Future<ApiResponse<dynamic>> requestOtp({required String email}) async {
    return postRequest(
      ApiEndpoints.auth.requestOtp,
      data: {'email': email},
      ignoreData: true,
    );
  }

  Future<ApiResponse<dynamic>> resendOtp({required String email}) async {
    return postRequest(
      ApiEndpoints.auth.resendOtp,
      data: {'email': email},
      ignoreData: true,
    );
  }

  // verify OTP and login user, return user details and auth tokens
  Future<ApiResponse<OtpAuthResponse>> verifyOtp({
    required String email,
    required String otp,
  }) async {
    return postRequest(
      ApiEndpoints.auth.verifyOtp,
      data: {'email': email, 'otp': otp},
    );
  }

  // Future<ApiResponse<OtpAuthResponse>> verifyOtp({
  //   required String email,
  //   required String otp,
  // }) async {
  //   final Response response = await dio.post(
  //     ApiEndpoints.auth.verifyOtp,
  //     data: {'email': email, 'otp': otp},
  //   );

  //   final raw = response.data;
  //   final body = raw is Map<String, dynamic>
  //       ? raw
  //       : Map<String, dynamic>.from(raw as Map);
  //   final payload =
  //       body['data'] is Map<String, dynamic>
  //           ? body['data'] as Map<String, dynamic>
  //           : body;

  //   if ((response.statusCode ?? 0) < 200 || (response.statusCode ?? 0) >= 300) {
  //     return ApiResponse<OtpAuthResponse>(
  //       code: response.statusCode ?? 0,
  //       success: false,
  //       message: (body['message'] ?? 'OTP verification failed').toString(),
  //     );
  //   }

  //   return ApiResponse<OtpAuthResponse>(
  //     code: response.statusCode ?? 0,
  //     success: true,
  //     message: (body['message'] ?? 'OTP verified successfully').toString(),
  //     data: OtpAuthResponse.fromJson(payload),
  //   );
  // }

  Future<ApiResponse<AuthUser>> login({
    required String email,
    required String password,
    required bool rememberMe,
  }) async {
    ApiResponse<AuthUser> response = await postRequest(
      ApiEndpoints.auth.login,
      data: {'email': email, 'password': password, 'rememberMe': rememberMe},
    );
    log("response status ${response.code}");
    return response;
  }

  // reset password by verifying token and get email
  Future<ApiResponse> validateResetPasswordToken({
    required String token,
  }) async {
    return getRequest(ApiEndpoints.auth.resetPasswordToken(token: token));
  }

  // reset password by sending link to email
  Future<ApiResponse> resetPassword({required String email}) async {
    return postRequest(
      ApiEndpoints.auth.resetPassword,
      data: {'email': email},
      ignoreData: false,
    );
  }

  // forgot password
  Future<ApiResponse> forgotPassword({required String email}) async {
    return postRequest(
      ApiEndpoints.auth.forgotPassword,
      data: {'email': email},
      // ignoreData: false,
    );
  }

  // Verify OTP for 2FA login or setup
  Future<ApiResponse<AuthUser>> verifyTwoFactorLogin({
    required String challengeId,
    required String code,
  }) async {
    return postRequest(
      ApiEndpoints.auth.twoFactorLoginVerify,
      data: {'challengeId': challengeId, 'code': code},
    );
  }

  // verify OTP for 2FA setup
  Future<ApiResponse> verifyTwoFactorSetup({required String code}) async {
    return postRequest(
      ApiEndpoints.auth.twoFactorSetupVerify,
      data: {'code': code},
    );
  }

  // enable 2FA for user

  // submit phone number for SMS 2FA setup
  Future<ApiResponse> submitTwoFactorSmsPhone({
    required String phoneNumber,
  }) async {
    return postRequest(
      ApiEndpoints.auth.twoFactorSetupSms,
      data: {'phoneNumber': phoneNumber},
      ignoreData: true,
    );
  }

  /// Updates the authenticated user's 2FA enabled state.
  Future<ApiResponse> updateTwoFactorStatus({required bool enabled}) async {
    return patchRequest(
      ApiEndpoints.user.myTwoFactorSettings,
      data: {'enabled': enabled},
      ignoreData: true,
    );
  }

  // reset password by verifying token and setting new password
  Future<ApiResponse> resetPasswordWithToken({
    required String token,
    required String password,
  }) async {
    return postRequest(
      ApiEndpoints.auth.resetPassword,
      data: {'token': token, 'password': password},
    );
  }

  // validate invite token and get inviter details
  Future<ApiResponse<InviteValidation>> validateInviteToken({
    required InviteType inviteType,
    required String token,
  }) async {
    final endpoint = switch (inviteType) {
      InviteType.faculty => ApiEndpoints.invite.facultyValidate,
      InviteType.guardian => ApiEndpoints.invite.familyValidate,
      InviteType.student => ApiEndpoints.invite.studentValidate,
    };
    return postRequest(endpoint, data: {'token': token});
  }

  // validate & accept invite token Faculty
  Future<ApiResponse<AuthUser>> acceptInvite({
    required InviteType type,
    required String token,
    required String password,
    required String confirmPassword,
  }) async {
    final endpoint = switch (type) {
      InviteType.faculty => ApiEndpoints.invite.facultyAccept,
      InviteType.guardian => ApiEndpoints.invite.familyAccept,
      InviteType.student => ApiEndpoints.invite.studentAccept,
    };
    return postRequest(
      endpoint,
      data: {
        'token': token,
        'password': password,
        if (InviteType.faculty == type) 'confirmPassword': confirmPassword,
      },
    );
  }

  // Future<ApiResponse<String>> getResetTokenEmail(String token) async {
  //   return getRequest(ApiEndpoints.auth.getResetTokenEmail(token: token));
  // }

  // Future<ApiResponse<RefreshToken>> refreshToken({
  //   required String refreshToken,
  // }) async {
  //   return postRequest(

  //     data: {'refreshToken': refreshToken},
  //   );
  // }

  Future<ApiResponse<User>> joinWithInviteLink({
    required String inviteCode,
  }) async {
    return postRequest(
      ApiEndpoints.auth.joinWithInviteLink,
      data: {'token': inviteCode},
    );
  }

  // get inviter details
  Future<ApiResponse<User>> getInviterDetails({
    required String inviteCode,
  }) async {
    return getRequest(ApiEndpoints.auth.getInviterDetails(token: inviteCode));
  }
}
