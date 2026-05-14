import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pawplan/core/navigation/navigation_helper.dart';
import 'package:pawplan/core/navigation/routes.dart';
import 'package:pawplan/core/theme/theme_manager.dart';
import 'package:pawplan/flavors.dart';
import 'package:pawplan/screens/auth/splash/controller/splash_controller.dart';

class SplashScreen extends GetView<SplashController> {
  static const String routeName = '/splashScreen';

  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ThemeManager.backgroundColor,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 32.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 116.w,
                  height: 116.w,
                  decoration: const BoxDecoration(
                    color: ThemeManager.whiteColor,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Color(0x1F000000),
                        blurRadius: 24,
                        offset: Offset(0, 12),
                      ),
                    ],
                  ),
                  child: Icon(
                    Icons.pets_rounded,
                    color: ThemeManager.primaryColor,
                    size: 58.sp,
                  ),
                ),
                SizedBox(height: 28.h),
                InkWell(
                  onTap: () {
                    NavigationHelper.removeAllAndNavigateTo(
                      Routes.onboardingScreen,
                    );
                  },

                  child: Text(
                    F.title,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: ThemeManager.blackShade1,
                      fontSize: 32.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                SizedBox(height: 10.h),
                Text(
                  'Train smarter. Bond deeper.',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: ThemeManager.neutralColor,
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 40.h),
                // SizedBox(
                //   width: 30.w,
                //   height: 30.w,
                //   child: const CircularProgressIndicator(
                //     strokeWidth: 3,
                //     color: ThemeManager.primaryColor,
                //   ),
                // ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
