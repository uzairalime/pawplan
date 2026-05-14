import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pawplan/core/app_assets/assets.gen.dart';
import 'package:pawplan/core/navigation/routes.dart';
import 'package:pawplan/core/theme/theme_manager.dart';
import 'package:pawplan/screens/common/base_scaffold.dart';
import 'package:pawplan/screens/common/custom_app_bar.dart';
import 'package:pawplan/screens/common/custom_text_button.dart';
import 'package:pawplan/screens/common/otp_input.dart';
import 'package:pawplan/screens/auth/otpscreen/controller/otp_controller.dart';

class OtpScreen extends StatelessWidget {
  static const String routeName = Routes.otpScreen;

  const OtpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final OtpController controller = Get.find<OtpController>();

    return BaseScaffold(
      backgroundColor: ThemeManager.authBackgroundMiddle,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              ThemeManager.authBackgroundTop,
              ThemeManager.authBackgroundMiddle,
              ThemeManager.authBackgroundBottom,
            ],
          ),
        ),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 32.w),
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: Column(
                    children: [
                      SizedBox(height: 18.h),
                      CustomAppBar(
                        title: 'Pawsitive Growth',
                        isBackBtn: true,
                        compact: true,
                        centerTitle: true,
                        showBackButtonCircle: false,
                        padding: EdgeInsets.zero,
                      ),
                      SizedBox(height: 34.h),
                      // const StepProgressRow(totalSteps: 4, currentStep: 1),
                      // SizedBox(height: 34.h),
                      const _ProfileImage(),
                      SizedBox(height: 28.h),
                      Obx(
                        () => Container(
                          width: double.infinity,
                          padding: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 24.h),
                          decoration: BoxDecoration(
                            color: ThemeManager.whiteColor,
                            borderRadius: BorderRadius.circular(24.r),
                            boxShadow: const [
                              BoxShadow(
                                color: Color(0x0FFF9A6A),
                                blurRadius: 28,
                                offset: Offset(0, 14),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              Text(
                                'Verify Your Email',
                                textAlign: TextAlign.center,
                                style: Theme.of(context).textTheme.headlineMedium
                                    ?.copyWith(
                                      color: ThemeManager.authTitleColor,
                                      fontSize: 24.sp,
                                      fontWeight: FontWeight.w800,
                                      height: 1.1,
                                    ),
                              ),
                              SizedBox(height: 10.h),
                              RichText(
                                textAlign: TextAlign.center,
                                text: TextSpan(
                                  style: TextStyle(
                                    color: ThemeManager.authBodyColor,
                                    fontFamily: ThemeManager.fontFamily,
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w500,
                                    height: 1.25,
                                  ),
                                  children: [
                                    const TextSpan(
                                      text: "We've sent a 4-digit code to\n",
                                    ),
                                    TextSpan(
                                      text:
                                          '${controller.email.value.isEmpty ? 'your email address' : controller.email.value}. ',
                                      style: const TextStyle(
                                        color: ThemeManager.buttonPrimaryColor,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                    const TextSpan(
                                      text:
                                          "Please enter it\nbelow to fetch your pup's profile.",
                                      style: TextStyle(
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(height: 30.h),
                              OtpInput(
                                controller: controller.otpController,
                                onCompleted: (_) => controller.verifyOtp(),
                              ),
                              SizedBox(height: 32.h),
                              Text(
                                "Didn't receive the code?",
                                style: TextStyle(
                                  color: ThemeManager.authMutedTextColor,
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              SizedBox(height: 8.h),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.access_time_filled_rounded,
                                    size: 14.sp,
                                    color: ThemeManager.authMutedTextColor,
                                  ),
                                  SizedBox(width: 6.w),
                                  GestureDetector(
                                    onTap: controller.isResending.value
                                        ? null
                                        : controller.resendCode,
                                    child: Text(
                                      controller.isResending.value
                                          ? 'Resending...'
                                          : 'Resend Code',
                                      style: TextStyle(
                                        color: ThemeManager.buttonPrimaryColor,
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),

                      SizedBox(height: 36.h),
                      Obx(
                        () => CustomTextButton(
                          btnText: 'Verify',
                          suffixIconData: Icons.arrow_forward_rounded,
                          btnOnTap: controller.verifyOtp,
                          loading: controller.isVerifying.value,
                        ),
                      ),
                      SizedBox(height: 22.h),
                      GestureDetector(
                        onTap: controller.tryAnotherEmail,
                        child: Text(
                          'Try another email address',
                          style: TextStyle(
                            color: ThemeManager.textPrimaryColor,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      SizedBox(height: 46.h),
                      Text(
                        'TRAINING MADE SIMPLE',
                        style: TextStyle(
                          color: ThemeManager.authMutedTextColor,
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w500,
                          letterSpacing: 2,
                        ),
                      ),
                      SizedBox(height: 22.h),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _ProfileImage extends StatelessWidget {
  const _ProfileImage();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 130.w,
      height: 130.w,
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: ThemeManager.whiteColor,
        shape: BoxShape.circle,
        boxShadow: const [
          BoxShadow(
            color: Color(0x22000000),
            blurRadius: 24,
            offset: Offset(0, 12),
          ),
        ],
      ),
      child: ClipOval(
        child: Container(
          color: ThemeManager.authTitleColor,
          padding: EdgeInsets.all(24.w),
          child: Assets.images.pngIcons.buzzyIcon.image(fit: BoxFit.contain),
        ),
      ),
    );
  }
}
