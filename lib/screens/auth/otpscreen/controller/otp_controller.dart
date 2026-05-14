import 'package:flutter/material.dart';
import 'package:pawplan/core/base/base_controller.dart';
import 'package:pawplan/core/navigation/navigation_helper.dart';
import 'package:pawplan/core/navigation/routes.dart';
import 'package:pawplan/data/models/data_models/otp_auth_response/otp_auth_response.dart';
import 'package:pawplan/data/repositories/auth/auth_repository.dart';
import 'package:pawplan/data/store/key_value_storage.dart';
import 'package:pawplan/utils/toast_message.dart';
import 'package:get/get.dart';

class OtpController extends BaseController {
  final AuthRepository _authRepository = AuthRepository();
  final TextEditingController otpController = TextEditingController();
  final RxString email = ''.obs;
  final RxBool isResending = false.obs;
  final RxBool isVerifying = false.obs;

  @override
  void onInit() {
    super.onInit();
    final arguments = Get.arguments;
    if (arguments is Map && arguments['email'] is String) {
      email.value = (arguments['email'] as String).trim();
    } else {
      email.value =
          keyValueStorage.retrieveString(StorageKeys.pendingAuthEmail) ?? '';
    }
  }

  Future<void> verifyOtp() async {
    final currentOtp = otpController.text.trim();
    final currentEmail = email.value.trim();

    if (currentOtp.length < 4) {
      await ToastMessage.show(msg: 'Please enter the 4-digit OTP.');
      return;
    }

    if (currentEmail.isEmpty) {
      await ToastMessage.show(msg: 'Email address not found.');
      return;
    }

    try {
      isVerifying.value = true;
      final response = await _authRepository.verifyOtp(
        email: currentEmail,
        otp: currentOtp,
      );

      if (!response.success || response.data == null) {
        await ToastMessage.show(
          msg: response.message.isNotEmpty
              ? response.message
              : 'OTP verification failed.',
        );
        return;
      }

      final OtpAuthResponse authData = response.data!;
      await keyValueStorage.saveString(StorageKeys.accessToken, authData.token);
      await keyValueStorage.saveString(StorageKeys.userId, authData.user.id);
      await keyValueStorage.saveBool(
        StorageKeys.isProfileSet,
        authData.user.isProfileCompleted,
      );
      keyValueStorage.clearKeyValue(StorageKeys.pendingAuthEmail);

      await ToastMessage.show(
        msg: response.message.isNotEmpty
            ? response.message
            : 'OTP verified successfully.',
      );

      if (authData.user.isProfileCompleted) {
        NavigationHelper.removeAllAndNavigateTo(Routes.home);
        return;
      }

      NavigationHelper.removeAllAndNavigateTo(Routes.dogInfoScreen);
    } catch (e) {
      ToastMessage.handleError(
        e: e,
        message: 'Failed to verify OTP. Please try again.',
      );
    } finally {
      isVerifying.value = false;
    }
  }

  Future<void> resendCode() async {
    final currentEmail = email.value.trim();
    if (currentEmail.isEmpty) {
      await ToastMessage.show(msg: 'Email address not found.');
      return;
    }

    try {
      isResending.value = true;
      otpController.clear();

      final response = await _authRepository.resendOtp(email: currentEmail);
      await ToastMessage.show(
        msg: response.message.isNotEmpty
            ? response.message
            : 'OTP resent successfully.',
      );
    } catch (e) {
      ToastMessage.handleError(
        e: e,
        message: 'Failed to resend OTP. Please try again.',
      );
    } finally {
      isResending.value = false;
    }
  }

  void tryAnotherEmail() {
    keyValueStorage.clearKeyValue(StorageKeys.pendingAuthEmail);
    NavigationHelper.replaceWith(Routes.onboardingScreen);
  }

  void goBack() {
    NavigationHelper.goBack();
  }

  @override
  void onClose() {
    otpController.dispose();
    super.onClose();
  }
}
