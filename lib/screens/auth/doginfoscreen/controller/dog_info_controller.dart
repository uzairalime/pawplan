import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pawplan/core/base/base_controller.dart';
import 'package:pawplan/core/navigation/navigation_helper.dart';
import 'package:pawplan/core/navigation/routes.dart';

enum DogGender { male, female }

class DogInfoController extends BaseController {
  final TextEditingController dogNameController = TextEditingController();
  final TextEditingController dogAgeController = TextEditingController();
  final Rx<DogGender> selectedGender = DogGender.male.obs;

  void selectGender(DogGender gender) {
    selectedGender.value = gender;
  }

  void uploadPicture() {
    // Hook image picker or upload flow here when backend/storage is ready.
  }

  void continueToNextStep() {
    NavigationHelper.navigateTo(Routes.breedSelectionScreen);
  }

  void goBack() {
    NavigationHelper.goBack();
  }

  @override
  void onClose() {
    dogNameController.dispose();
    dogAgeController.dispose();
    super.onClose();
  }
}
