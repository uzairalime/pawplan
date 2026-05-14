import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pawplan/core/navigation/routes.dart';
import 'package:pawplan/core/theme/theme_manager.dart';
import 'package:pawplan/screens/common/base_scaffold.dart';
import 'package:pawplan/screens/common/custom_app_bar.dart';
import 'package:pawplan/screens/common/custom_text_button.dart';
import 'package:pawplan/screens/common/custom_text_field.dart';
import 'package:pawplan/screens/common/step_progress_row.dart';
import 'package:pawplan/screens/auth/doginfoscreen/components/gender_selector.dart';
import 'package:pawplan/screens/auth/doginfoscreen/controller/dog_info_controller.dart';

class DogInfoScreen extends StatelessWidget {
  static const String routeName = Routes.dogInfoScreen;

  const DogInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final DogInfoController controller = Get.find<DogInfoController>();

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
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 18.h),
                      CustomAppBar(
                        title: 'Pawsitive Growth',
                        isBackBtn: true,
                        compact: true,
                        centerTitle: true,
                        showBackButtonCircle: false,
                        onBackTap: controller.goBack,
                        padding: EdgeInsets.zero,
                      ),
                      SizedBox(height: 34.h),
                      const Center(
                        child: StepProgressRow(totalSteps: 4, currentStep: 1),
                      ),
                      SizedBox(height: 34.h),
                      Center(
                        child: _UploadPictureButton(
                          onTap: controller.uploadPicture,
                        ),
                      ),
                      SizedBox(height: 28.h),
                      Center(
                        child: Text(
                          "Tell Us About Your Dog",
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.headlineMedium
                              ?.copyWith(
                                color: ThemeManager.authTitleColor,
                                fontSize: 24.sp,
                                fontWeight: FontWeight.w800,
                                height: 1.1,
                              ),
                        ),
                      ),
                      SizedBox(height: 10.h),
                      Center(
                        child: Text(
                          "Add your pup's basics so we can personalize the plan.",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: ThemeManager.authBodyColor,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                            height: 1.25,
                          ),
                        ),
                      ),
                      SizedBox(height: 30.h),
                      Container(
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
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const _FieldLabel('DOG NAME'),
                            SizedBox(height: 8.h),
                            CustomTextField(
                              hint: 'Buddy',
                              controller: controller.dogNameController,
                              textInputType: TextInputType.name,
                              textCapitalization: TextCapitalization.words,
                              prefixIcon: Icons.pets_rounded,
                              contentPadding: EdgeInsets.symmetric(
                                vertical: 14.h,
                              ),
                            ),
                            SizedBox(height: 18.h),
                            const _FieldLabel('DOG AGE'),
                            SizedBox(height: 8.h),
                            CustomTextField(
                              hint: '2 years',
                              controller: controller.dogAgeController,
                              textInputType: TextInputType.number,
                              textInputFormatter: [
                                FilteringTextInputFormatter.digitsOnly,
                              ],
                              prefixIcon: Icons.cake_outlined,
                              contentPadding: EdgeInsets.symmetric(
                                vertical: 14.h,
                              ),
                            ),
                            SizedBox(height: 22.h),
                            const _FieldLabel('GENDER'),
                            SizedBox(height: 10.h),
                            Obx(
                              () => GenderSelector(
                                selectedGender: controller.selectedGender.value,
                                onChanged: controller.selectGender,
                              ),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 38.h),
                      CustomTextButton(
                        btnText: 'Continue',
                        suffixIconData: Icons.arrow_forward_rounded,
                        btnOnTap: controller.continueToNextStep,
                      ),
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

class _UploadPictureButton extends StatelessWidget {
  final VoidCallback onTap;

  const _UploadPictureButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 126.w,
        height: 126.w,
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
        child: Center(
          child: Container(
            width: 108.w,
            height: 108.w,
            decoration: const BoxDecoration(
              color: ThemeManager.authInputFillColor,
              shape: BoxShape.circle,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.add_a_photo_outlined,
                  color: ThemeManager.buttonPrimaryColor,
                  size: 28.sp,
                ),
                SizedBox(height: 6.h),
                Text(
                  'Upload\nPicture',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: ThemeManager.authBodyColor,
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w800,
                    height: 1.15,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  final String label;

  const _FieldLabel(this.label);

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: TextStyle(
        color: ThemeManager.authBodyColor,
        fontSize: 11.sp,
        fontWeight: FontWeight.w800,
      ),
    );
  }
}
