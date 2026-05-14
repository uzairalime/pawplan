import 'package:pawplan/core/enums/enums.dart';
import 'package:pawplan/data/models/data_models/api_response/api_response.dart';
import 'package:pawplan/data/models/data_models/auth_user/auth_user.dart';
import 'package:pawplan/data/models/data_models/invite_validation/invite_validation.dart';
import 'package:pawplan/data/models/data_models/otp_auth_response/otp_auth_response.dart';
import 'package:pawplan/data/providers/api/auth/auth_api_provider.dart';
import 'package:pawplan/data/repositories/base/base_repository.dart';

class AuthRepository extends BaseRepository {
  AuthRepository._internal();

  static final AuthRepository _instance = AuthRepository._internal();

  factory AuthRepository() => _instance;

  final AuthApiProvider _apiProvider = AuthApiProvider();

  Future<ApiResponse<dynamic>> requestOtp({required String email}) async {
    final ApiResponse<dynamic> response = await _apiProvider.requestOtp(
      email: email,
    );
    return response;
  }

  Future<ApiResponse<dynamic>> resendOtp({required String email}) async {
    final ApiResponse<dynamic> response = await _apiProvider.resendOtp(
      email: email,
    );
    return response;
  }

  Future<ApiResponse<OtpAuthResponse>> verifyOtp({
    required String email,
    required String otp,
  }) async {
    final ApiResponse<OtpAuthResponse> response = await _apiProvider.verifyOtp(
      email: email,
      otp: otp,
    );
    return response;
  }

  // login user with email and password
  Future<ApiResponse<AuthUser>> login({
    required String email,
    required String password,
    required bool rememberMe,
  }) async {
    final ApiResponse<AuthUser> response = await _apiProvider.login(
      email: email,
      password: password,
      rememberMe: rememberMe,
    );
    return response;
  }

  // validate reset password token and get associated email
  Future<ApiResponse> resetPasswordValidate({required String token}) async {
    final response = await _apiProvider.validateResetPasswordToken(
      token: token,
    );
    return response;
  }

  // reset password by sending link to email
  Future<ApiResponse> resetPassword({required String email}) async {
    final ApiResponse response = await _apiProvider.resetPassword(email: email);
    return response;
  }

  // forgot password
  Future<ApiResponse> forgotPassword({required String email}) async {
    final ApiResponse response = await _apiProvider.forgotPassword(
      email: email,
    );
    return response;
  }

  // Verify OTP for 2FA login or setup
  Future<ApiResponse<AuthUser>> verifyTwoFactorLogin({
    required String challengeId,
    required String code,
  }) async {
    final ApiResponse<AuthUser> response = await _apiProvider
        .verifyTwoFactorLogin(challengeId: challengeId, code: code);
    return response;
  }

  // verify OTP for 2FA setup
  Future<ApiResponse> verifyTwoFactorSetup({required String code}) async {
    final response = await _apiProvider.verifyTwoFactorSetup(code: code);
    return response;
  }

  // submit phone number for 2FA SMS method
  Future<ApiResponse> submitTwoFactorSmsPhone({
    required String phoneNumber,
  }) async {
    final ApiResponse response = await _apiProvider.submitTwoFactorSmsPhone(
      phoneNumber: phoneNumber,
    );
    return response;
  }

  /// Updates the current authenticated user's 2FA status.
  Future<ApiResponse> updateTwoFactorStatus({required bool enabled}) async {
    final ApiResponse response = await _apiProvider.updateTwoFactorStatus(
      enabled: enabled,
    );
    return response;
  }

  // reset password using token from email link
  Future<ApiResponse> resetPasswordWithToken({
    required String token,
    required String password,
  }) async {
    final ApiResponse response = await _apiProvider.resetPasswordWithToken(
      token: token,
      password: password,
    );
    return response;
  }

  // validate invite token for faculty, student, or guardian
  Future<ApiResponse<InviteValidation>> validateInviteToken({
    required InviteType inviteType,
    required String token,
  }) async {
    final response = await _apiProvider.validateInviteToken(
      inviteType: inviteType,
      token: token,
    );
    return response;
  }

  // accept invite token and set password for faculty, student, or guardian
  Future<ApiResponse<AuthUser>> acceptInvite({
    required InviteType type,
    required String token,
    required String password,
    required String confirmPassword,
  }) async {
    final ApiResponse<AuthUser> response = await _apiProvider.acceptInvite(
      type: type,
      token: token,
      password: password,
      confirmPassword: confirmPassword,
    );
    return response;
  }

  @override
  Future<void> initialize() async {
    // await communityStore.initialize();
    // communityStore.setUseMemory(false);
  }

  @override
  Future<void> reset() async {
    // await communityStore.reset();
  }
}
