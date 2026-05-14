import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pawplan/core/app_assets/assets.gen.dart';
import 'package:pawplan/core/navigation/routes.dart';
import 'package:pawplan/core/theme/theme_manager.dart';
import 'package:pawplan/screens/common/base_scaffold.dart';
import 'package:pawplan/screens/common/custom_text_button.dart';
import 'package:pawplan/screens/common/step_progress_row.dart';
import 'package:pawplan/screens/auth/welcomescreen/controller/welcome_controller.dart';

class WelcomeScreen extends StatelessWidget {
  static const String routeName = Routes.welcomeScreen;

  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final WelcomeController controller = Get.find<WelcomeController>();

    return BaseScaffold(
      backgroundColor: ThemeManager.authBackgroundMiddle,
      body: Container(
        width: double.infinity,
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
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 28.w),
            child: Column(
              children: [
                Spacer(),
                const Center(
                  child: StepProgressRow(totalSteps: 4, currentStep: 4),
                ),
                // const Spacer(),
                SizedBox(height: 34.h),
                _SuccessBadge(),
                SizedBox(height: 34.h),
                Text(
                  'Welcome to\nPawsitive Growth',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: ThemeManager.authTitleColor,
                    fontSize: 32.sp,
                    fontWeight: FontWeight.w800,
                    height: 1.05,
                  ),
                ),
                SizedBox(height: 14.h),
                Text(
                  "Your dog's training path is ready. Start with simple daily lessons built around their breed, age, and goals.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: ThemeManager.authBodyColor,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    height: 1.45,
                  ),
                ),
                SizedBox(height: 36.h),
                _SummaryCard(),
                const Spacer(),
                CustomTextButton(
                  btnText: 'Start Training',
                  suffixIconData: Icons.arrow_forward_rounded,
                  btnOnTap: controller.startTraining,
                ),
                SizedBox(height: 18.h),
                Text(
                  'TRAINING MADE SIMPLE',
                  style: TextStyle(
                    color: ThemeManager.authMutedTextColor,
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 2,
                  ),
                ),
                SizedBox(height: 24.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SuccessBadge extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 138.w,
      height: 138.w,
      decoration: BoxDecoration(
        color: ThemeManager.whiteColor,
        shape: BoxShape.circle,
        boxShadow: const [
          BoxShadow(
            color: Color(0x22000000),
            blurRadius: 28,
            offset: Offset(0, 14),
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 112.w,
            height: 112.w,
            decoration: const BoxDecoration(
              color: ThemeManager.authInputFillColor,
              shape: BoxShape.circle,
            ),
            child: Padding(
              padding: EdgeInsets.all(24.w),
              child: Assets.images.pngIcons.buzzyIcon.image(
                fit: BoxFit.contain,
              ),
            ),
          ),
          Positioned(
            right: 8.w,
            bottom: 10.h,
            child: Container(
              width: 38.w,
              height: 38.w,
              decoration: const BoxDecoration(
                color: ThemeManager.authSuccessColor,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.check_rounded,
                color: ThemeManager.authTitleColor,
                size: 24.sp,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(18.w),
      decoration: BoxDecoration(
        color: ThemeManager.whiteColor,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: ThemeManager.authDividerColor),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0FFF9A6A),
            blurRadius: 24,
            offset: Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        children: [
          _SummaryRow(
            icon: Icons.pets_rounded,
            title: 'Personalized plan',
            subtitle: 'Daily lessons matched to your pup',
          ),
          Divider(height: 24.h, color: ThemeManager.authDividerColor),
          _SummaryRow(
            icon: Icons.emoji_events_rounded,
            title: 'Goal-based training',
            subtitle: 'Focused on the skills you selected',
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _SummaryRow({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 38.w,
          height: 38.w,
          decoration: BoxDecoration(
            color: ThemeManager.primaryColor.withValues(alpha: 0.18),
            borderRadius: BorderRadius.circular(10.r),
          ),
          child: Icon(
            icon,
            color: ThemeManager.buttonPrimaryColor,
            size: 20.sp,
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: ThemeManager.authBodyColor,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w800,
                ),
              ),
              SizedBox(height: 3.h),
              Text(
                subtitle,
                style: TextStyle(
                  color: ThemeManager.authMutedTextColor,
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
