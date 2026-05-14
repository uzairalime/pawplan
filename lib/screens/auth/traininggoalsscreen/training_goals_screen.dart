import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pawplan/core/navigation/routes.dart';
import 'package:pawplan/core/theme/theme_manager.dart';
import 'package:pawplan/screens/common/base_scaffold.dart';
import 'package:pawplan/screens/common/custom_app_bar.dart';
import 'package:pawplan/screens/common/custom_text_button.dart';
import 'package:pawplan/screens/common/step_progress_row.dart';
import 'package:pawplan/screens/auth/traininggoalsscreen/components/goal_card.dart';
import 'package:pawplan/screens/auth/traininggoalsscreen/controller/training_goals_controller.dart';

class TrainingGoalsScreen extends StatelessWidget {
  static const String routeName = Routes.trainingGoalsScreen;

  const TrainingGoalsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final TrainingGoalsController controller =
        Get.find<TrainingGoalsController>();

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
                      SizedBox(height: 28.h),
                      const Center(
                        child: StepProgressRow(totalSteps: 4, currentStep: 3),
                      ),
                      SizedBox(height: 30.h),
                      Center(
                        child: Text(
                          'What are your\ngoals?',
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.headlineMedium
                              ?.copyWith(
                                color: ThemeManager.authTitleColor,
                                fontSize: 30.sp,
                                fontWeight: FontWeight.w800,
                                height: 1.05,
                              ),
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Center(
                        child: Text(
                          "Pick as many as you'd like. We'll tailor your\ndaily training path based on these choices.",
                          style: TextStyle(
                            color: ThemeManager.authBodyColor,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                            height: 1.25,
                          ),
                        ),
                      ),
                      SizedBox(height: 24.h),
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: controller.goals.length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12.w,
                          mainAxisSpacing: 12.h,
                          childAspectRatio: 1,
                        ),
                        itemBuilder: (context, index) {
                          final goal = controller.goals[index];
                          return Obx(
                            () => GoalCard(
                              goal: goal,
                              isSelected: controller.selectedGoalIndexes
                                  .contains(index),
                              onTap: () => controller.toggleGoal(index),
                            ),
                          );
                        },
                      ),
                      SizedBox(height: 28.h),
                      const _MotivationCard(),
                      SizedBox(height: 28.h),
                      CustomTextButton(
                        btnText: 'Finish Setup',
                        suffixIconData: Icons.rocket_launch_rounded,
                        btnOnTap: controller.finishSetup,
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

class _MotivationCard extends StatelessWidget {
  const _MotivationCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100.h,
      width: double.infinity,
      padding: EdgeInsets.all(18.w),
      decoration: BoxDecoration(
        color: ThemeManager.buttonInvertedColor,
        borderRadius: BorderRadius.circular(18.r),
        boxShadow: const [
          BoxShadow(
            color: Color(0x22000000),
            blurRadius: 22,
            offset: Offset(0, 12),
          ),
        ],
      ),
      child: Align(
        alignment: Alignment.bottomLeft,
        child: Text(
          '"The best journey starts with a single\npaw print."',
          style: TextStyle(
            color: ThemeManager.whiteColor,
            fontSize: 12.sp,
            fontWeight: FontWeight.w700,
            height: 1.25,
          ),
        ),
      ),
    );
  }
}
