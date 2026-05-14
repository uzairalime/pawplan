import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pawplan/core/app_assets/assets.gen.dart';
import 'package:pawplan/core/theme/theme_manager.dart';
import 'package:pawplan/utils/form_validations.dart';
import 'package:pawplan/screens/common/custom_text_button.dart';
import 'package:pawplan/screens/common/custom_text_field.dart';
import 'package:pawplan/screens/auth/onboardingscreen/controller/onboarding_controller.dart';

class OnboardingScreen extends StatelessWidget {
  static const String routeName = '/onboardingScreen';

  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final OnboardingController controller = Get.find<OnboardingController>();

    return Scaffold(
      backgroundColor: const Color(0xFFFFF8F1),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFFFF2DD), Color(0xFFFFF8F5), Color(0xFFFFF1E8)],
          ),
        ),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: Column(
                    children: [
                      SizedBox(height: 86.h),
                      const _PawLogo(),
                      SizedBox(height: 26.h),
                      Text(
                        'Pawsitive Growth',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.headlineMedium
                            ?.copyWith(
                              color: const Color(0xFF2C160F),
                              fontSize: 34.sp,
                              fontWeight: FontWeight.w800,
                              height: 1.05,
                            ),
                      ),
                      SizedBox(height: 16.h),
                      Text(
                        'Start Your Journey',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: const Color(0xFF5B4033),
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: 44.h),
                      _EmailCard(controller: controller),
                      SizedBox(height: 42.h),
                      const _TrustedByPill(),
                      SizedBox(height: 58.h),
                      const _BottomMark(),
                      SizedBox(height: 28.h),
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

class _PawLogo extends StatelessWidget {
  const _PawLogo();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 70.w,
      height: 70.w,
      decoration: BoxDecoration(
        color: const Color(0xFFFFB000),
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: const [
          BoxShadow(
            color: Color(0x22FFB000),
            blurRadius: 24,
            offset: Offset(0, 12),
          ),
        ],
      ),
      child: Icon(
        Icons.pets_rounded,
        color: const Color(0xFF57320C),
        size: 38.sp,
      ),
    );
  }
}

class _EmailCard extends StatelessWidget {
  const _EmailCard({required this.controller});

  final OnboardingController controller;

  @override
  Widget build(BuildContext context) {
    return Container(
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
      child: Form(
        key: controller.formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'EMAIL ADDRESS',
              style: TextStyle(
                color: const Color(0xFF4C3931),
                fontSize: 11.sp,
                fontWeight: FontWeight.w800,
              ),
            ),
            SizedBox(height: 8.h),
            SizedBox(
              height: 74.h,
              child: CustomTextField(
                hint: 'hello@pawsitive.com',
                controller: controller.emailController,
                textInputType: TextInputType.emailAddress,
                prefixIcon: Icons.mail_outline_rounded,
                contentPadding: EdgeInsets.symmetric(vertical: 14.h),
                validator: emailValidator,
                onFieldSubmitted: (_) => controller.getStarted(),
              ),
            ),
            SizedBox(height: 22.h),
            Obx(
              () => CustomTextButton(
                btnText: 'Continue',
                suffixIconData: Icons.arrow_forward_rounded,
                btnOnTap: controller.getStarted,
                loading: controller.isSubmitting.value,
              ),
            ),
            SizedBox(height: 26.h),
            const Divider(color: Color(0xFFFFE6DE), height: 1),
            SizedBox(height: 26.h),
            Center(
              child: RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: TextStyle(
                    color: const Color(0xFF5D4D45),
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w700,
                    fontFamily: ThemeManager.fontFamily,
                  ),
                  children: const [
                    TextSpan(text: "Don't have an account? "),
                    TextSpan(
                      text: 'Join the pack',
                      style: TextStyle(color: Color(0xFF9A6A00)),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TrustedByPill extends StatelessWidget {
  const _TrustedByPill();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 43.h,
      padding: EdgeInsets.symmetric(horizontal: 22.w),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFCF8),
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(color: const Color(0xFFFFE8DD)),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 68.w,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                _Avatar(
                  left: 0,
                  image: Assets.images.pngIcons.demoAvatar.provider(),
                ),
                _Avatar(
                  left: 22.w,
                  image: Assets.images.pngIcons.teacherAvatar.provider(),
                ),
                Positioned(
                  left: 44.w,
                  top: 8.h,
                  child: Container(
                    width: 28.w,
                    height: 28.w,
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(
                      color: Color(0xFF75D58E),
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '+2k',
                      style: TextStyle(
                        color: const Color(0xFF0B5B24),
                        fontSize: 9.sp,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 22.w),
          Expanded(
            child: Text(
              'Trusted by 2,000+ dog\nowners',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: const Color(0xFF5B4033),
                fontSize: 12.sp,
                fontWeight: FontWeight.w800,
                height: 1.15,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar({required this.left, required this.image});

  final double left;
  final ImageProvider image;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: left,
      top: 8.h,
      child: Container(
        width: 28.w,
        height: 28.w,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: ThemeManager.whiteColor, width: 2),
          image: DecorationImage(image: image, fit: BoxFit.cover),
        ),
      ),
    );
  }
}

class _BottomMark extends StatelessWidget {
  const _BottomMark();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Icons.local_florist_outlined,
          color: const Color(0xFFD7B88B),
          size: 18.sp,
        ),
        SizedBox(width: 8.w),
        Container(
          width: 42.w,
          height: 4.h,
          decoration: BoxDecoration(
            color: const Color(0xFFD7B88B),
            borderRadius: BorderRadius.circular(999.r),
          ),
        ),
      ],
    );
  }
}
