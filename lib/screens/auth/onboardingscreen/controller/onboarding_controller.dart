import 'package:pawplan/core/base/base_controller.dart';
import 'package:pawplan/core/navigation/navigation_helper.dart';
import 'package:pawplan/core/navigation/routes.dart';
import 'package:pawplan/data/repositories/auth/auth_repository.dart';
import 'package:pawplan/data/store/key_value_storage.dart';
import 'package:pawplan/utils/form_validations.dart';
import 'package:pawplan/utils/toast_message.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OnboardingController extends BaseController {
  final AuthRepository _authRepository = AuthRepository();
  final TextEditingController emailController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final RxBool isSubmitting = false.obs;

  Future<void> getStarted() async {
    if (!(formKey.currentState?.validate() ?? false)) {
      return;
    }

    final email = emailController.text.trim();
    if (emailValidator(email) != null) {
      return;
    }

    try {
      isSubmitting.value = true;
      final response = await _authRepository.requestOtp(email: email);

      if (!response.success) {
        await ToastMessage.show(
          msg: response.message.isNotEmpty
              ? response.message
              : 'Unable to send OTP right now.',
        );
        return;
      }

      await keyValueStorage.saveString(StorageKeys.pendingAuthEmail, email);

      await ToastMessage.show(
        msg: response.message.isNotEmpty
            ? response.message
            : 'OTP sent successfully.',
      );

      NavigationHelper.navigateTo(
        Routes.otpScreen,
        arguments: {'email': email},
      );
    } catch (e) {
      ToastMessage.handleError(
        e: e,
        message: 'Failed to send OTP. Please try again.',
      );
    } finally {
      isSubmitting.value = false;
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    super.onClose();
  }
}
