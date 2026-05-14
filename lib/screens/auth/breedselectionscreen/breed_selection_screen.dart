import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pawplan/core/navigation/routes.dart';
import 'package:pawplan/core/theme/theme_manager.dart';
import 'package:pawplan/screens/auth/breedselectionscreen/components/breed_card.dart';
import 'package:pawplan/screens/auth/breedselectionscreen/controller/breed_selection_controller.dart';
import 'package:pawplan/screens/common/base_scaffold.dart';
import 'package:pawplan/screens/common/custom_app_bar.dart';
import 'package:pawplan/screens/common/custom_text_button.dart';
import 'package:pawplan/screens/common/custom_text_field.dart';
import 'package:pawplan/screens/common/step_progress_row.dart';

class BreedSelectionScreen extends StatelessWidget {
  static const String routeName = Routes.breedSelectionScreen;

  const BreedSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final BreedSelectionController controller =
        Get.find<BreedSelectionController>();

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
                padding: EdgeInsets.symmetric(horizontal: 24.w),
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
                        onBackTap: controller.goBack,
                        padding: EdgeInsets.zero,
                      ),
                      SizedBox(height: 28.h),
                      const StepProgressRow(totalSteps: 4, currentStep: 2),
                      SizedBox(height: 28.h),
                      Text(
                        "What's their\nbreed?",
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.headlineMedium
                            ?.copyWith(
                              color: ThemeManager.authTitleColor,
                              fontSize: 30.sp,
                              fontWeight: FontWeight.w800,
                              height: 1.05,
                            ),
                      ),
                      SizedBox(height: 12.h),
                      Text(
                        "We'll tailor your training plan based on\ncommon traits and energy levels.",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: ThemeManager.authBodyColor,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w500,
                          height: 1.25,
                        ),
                      ),
                      SizedBox(height: 28.h),
                      CustomTextField(
                        hint: 'Search breeds (e.g. Labrador, Poo)',
                        controller: controller.searchController,
                        textInputType: TextInputType.text,
                        prefixIcon: Icons.search_rounded,
                        contentPadding: EdgeInsets.symmetric(vertical: 14.h),
                      ),
                      SizedBox(height: 24.h),
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: controller.breeds.length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12.w,
                          mainAxisSpacing: 12.h,
                          childAspectRatio: 0.88,
                        ),
                        itemBuilder: (context, index) {
                          final breed = controller.breeds[index];
                          return Obx(
                            () => BreedCard(
                              breed: breed,
                              isSelected:
                                  controller.selectedBreedIndex.value == index,
                              onTap: () => controller.selectBreed(index),
                            ),
                          );
                        },
                      ),
                      SizedBox(height: 28.h),
                      CustomTextButton(
                        btnText: 'Next Step',
                        suffixIconData: Icons.arrow_forward_rounded,
                        btnOnTap: controller.goNext,
                      ),
                      SizedBox(height: 24.h),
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
