import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pawplan/core/theme/theme_manager.dart';
import 'package:pinput/pinput.dart';

class OtpInput extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String>? onCompleted;
  final int length;

  const OtpInput({
    super.key,
    required this.controller,
    this.onCompleted,
    this.length = 4,
  });

  @override
  Widget build(BuildContext context) {
    final baseTheme = PinTheme(
      width: 45.w,
      height: 55.h,
      textStyle: TextStyle(
        color: ThemeManager.buttonPrimaryColor,
        fontSize: 20.sp,
        fontWeight: FontWeight.w500,
      ),
      decoration: BoxDecoration(
        color: ThemeManager.authInputFillColor,
        borderRadius: BorderRadius.circular(10.r),
      ),
    );

    return Pinput(
      length: length,
      controller: controller,
      keyboardType: TextInputType.number,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      defaultPinTheme: baseTheme,
      focusedPinTheme: baseTheme.copyWith(
        decoration: baseTheme.decoration?.copyWith(
          border: Border.all(color: ThemeManager.primaryColor),
        ),
      ),
      submittedPinTheme: baseTheme,
      separatorBuilder: (_) => SizedBox(width: 11.w),
      onCompleted: onCompleted,
    );
  }
}
