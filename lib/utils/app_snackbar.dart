import 'package:pawplan/core/app_assets/assets.gen.dart';
import 'package:pawplan/core/theme/theme_manager.dart';
import 'package:pawplan/screens/common/app_text.dart';
import 'package:pawplan/screens/common/svg_asset_image.dart';
import 'package:pawplan/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart' hide Trans;

class AppSnackBar {
  static Future<void> show({
    required String title,
    String? message,
    String? icon,
    Color iconColor = ThemeManager.green600,
    Color colorTitle = ThemeManager.caribbeanGreen700,
    Color colorText = ThemeManager.caribbeanGreen800,
    Color backgroundColor = ThemeManager.aquamarineGreen,
    SnackPosition? snackPosition,
    Duration duration = const Duration(seconds: 3),
    bool showCloseIcon = true,
    bool isError = false,
  }) async {
    if (Get.isSnackbarOpen) Get.closeAllSnackbars();

    Get.rawSnackbar(
      backgroundColor: isError ? ThemeManager.errorBase : backgroundColor,
      titleText: const SizedBox.shrink(),
      snackPosition: snackPosition ?? SnackPosition.TOP,
      duration: duration,
      animationDuration: const Duration(milliseconds: 300),
      borderRadius: 16,
      borderWidth: 1,
      borderColor: isError
          ? ThemeManager.errorSoft
          : ThemeManager.caribbeanGreen500,
      margin: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
      padding: EdgeInsets.symmetric(
        horizontal: 12.w,
        vertical: 6.h,
      ).copyWith(bottom: 12.h),

      messageText: GestureDetector(
        onTap: showCloseIcon ? Get.closeAllSnackbars : null,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SvgAssetImage(
              imagePath: isError
                  ? Assets.images.svgIcons.pendingIcon
                  : icon ?? Assets.images.svgIcons.eyeClose,
              color: isError ? ThemeManager.whiteColor : iconColor,
            ),
            8.pw,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(
                    text: title,
                    fontSize: 16.sp,
                    color: isError ? ThemeManager.whiteColor : colorTitle,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (message != null)
                    Padding(
                      padding: EdgeInsets.only(top: 4.h),
                      child: AppText(
                        text: message,
                        color: isError ? ThemeManager.whiteColor : colorText,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
