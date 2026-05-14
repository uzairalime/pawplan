import 'package:pawplan/core/theme/theme_manager.dart';
import 'package:pawplan/utils/app_snackbar.dart';
import 'package:pawplan/utils/log.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class ToastMessage {
  static Future<void> show({
    required String msg,
    Color? backgroundColor,
    Toast toastLength = Toast.LENGTH_SHORT,
    ToastGravity gravity = ToastGravity.BOTTOM,
  }) async {
    {
      Fluttertoast.showToast(
        msg: msg,
        toastLength: toastLength,
        gravity: gravity,
        timeInSecForIosWeb: 1,
        backgroundColor: backgroundColor ?? ThemeManager.primaryColor,
        textColor: ThemeManager.blackColor,
        fontSize: 14,
      );
    }
  }

  static void handleError({required Object e, String? message}) {
    Log.error(message ?? 'Failed', e.toString());
    AppSnackBar.show(
      title: message ?? e.toString(),
      // icon: Assets.images.svg.closeIcon,
    );
  }
}
