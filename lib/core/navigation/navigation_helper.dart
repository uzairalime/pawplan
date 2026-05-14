import 'package:pawplan/utils/toast_message.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart' hide Trans;
//Use this navigation helper for all the navigation (Don't use get.to etc directly in the code.)

class NavigationHelper {
  static void navigateTo(
    String route, {
    dynamic arguments,
    Map<String, String>? parameters,
  }) {
    Get.toNamed(route, arguments: arguments, parameters: parameters);
  }

  static void replaceWith(String route, {dynamic arguments}) {
    Get.offNamed(route, arguments: arguments);
  }

  static void removeAllAndNavigateTo(
    String route, {
    dynamic arguments,
    Map<String, String>? parameters,
  }) {
    Get.offAllNamed(route, arguments: arguments, parameters: parameters);
  }

  static void goBack() {
    if (Get.isDialogOpen ?? false) {
      Get.back();
    } else {
      Get.back();
    }
  }

  static void navigateWithCondition(
    String route, {
    dynamic arguments,
    Map<String, String>? parameters,
    required bool Function() condition,
    String? message,
  }) {
    if (condition()) {
      navigateTo(route, arguments: arguments, parameters: parameters);
    } else {
      ToastMessage.show(msg: 'no_permission');
    }
  }

  static void navigateAfterCheck(
    String route, {
    dynamic arguments,
    required Future<bool> Function() check,
  }) async {
    final bool canNavigate = await check();
    if (canNavigate) {
      navigateTo(route, arguments: arguments);
    } else {
      ToastMessage.show(msg: 'no_permission');
    }
  }

  static void navigateUntil(
    String route, {
    dynamic arguments,
    required bool Function(Route<dynamic>) predicate,
  }) {
    Get.until(predicate);
    navigateTo(route, arguments: arguments);
  }

  static void popUntil({
    dynamic arguments,
    required bool Function(Route<dynamic>) predicate,
  }) {
    Get.until(predicate);
  }
}
