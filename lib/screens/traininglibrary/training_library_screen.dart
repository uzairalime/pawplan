import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pawplan/core/navigation/routes.dart';
import 'package:pawplan/core/theme/theme_manager.dart';
import 'package:pawplan/screens/common/base_scaffold.dart';
import 'package:pawplan/screens/common/custom_app_bar.dart';
import 'package:pawplan/screens/home/components/training_lecture_card.dart';
import 'package:pawplan/screens/traininglibrary/controller/training_library_controller.dart';

class TrainingLibraryScreen extends StatelessWidget {
  static const String routeName = Routes.trainingLibraryScreen;

  const TrainingLibraryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final TrainingLibraryController controller =
        Get.find<TrainingLibraryController>();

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
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(20.w, 6.h, 20.w, 24.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomAppBar(
                title: 'Training Library',
                isBackBtn: true,
                compact: true,
                centerTitle: true,
                titleColor: ThemeManager.buttonPrimaryColor,
                backIconColor: ThemeManager.primaryColor,
                showBackButtonCircle: false,
                onBackTap: controller.goBack,
              ),
              SizedBox(height: 22.h),
              Text(
                'Training',
                style: TextStyle(
                  color: ThemeManager.authTitleColor,
                  fontSize: 30.sp,
                  fontWeight: FontWeight.w900,
                  height: 1,
                ),
              ),
              SizedBox(height: 7.h),
              Text(
                "Level up your pup's skills today",
                style: TextStyle(
                  color: ThemeManager.authMutedTextColor,
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 22.h),
              SizedBox(
                height: 38.h,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: controller.categories.length,
                  separatorBuilder: (_, _) => SizedBox(width: 8.w),
                  itemBuilder: (context, index) {
                    return Obx(
                      () => _LibraryCategoryChip(
                        label: controller.categories[index],
                        isSelected:
                            controller.selectedCategoryIndex.value == index,
                        onTap: () => controller.selectCategory(index),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 24.h),
              Obx(
                () => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      controller.categories[controller
                                  .selectedCategoryIndex
                                  .value] ==
                              'All'
                          ? 'All Lessons'
                          : controller.categories[controller
                                .selectedCategoryIndex
                                .value],
                      style: TextStyle(
                        color: ThemeManager.authTitleColor,
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    SizedBox(height: 12.h),
                    ...controller.filteredLectures.map(
                      (lecture) => Padding(
                        padding: EdgeInsets.only(bottom: 14.h),
                        child: TrainingLectureCard(
                          lecture: lecture,
                          onStart: () => controller.startLecture(lecture),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LibraryCategoryChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _LibraryCategoryChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected
              ? ThemeManager.primaryColor
              : ThemeManager.whiteColor,
          borderRadius: BorderRadius.circular(999.r),
          border: Border.all(
            color: isSelected
                ? ThemeManager.primaryColor
                : ThemeManager.authDividerColor,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: ThemeManager.primaryColor.withValues(alpha: 0.22),
                    blurRadius: 14,
                    offset: const Offset(0, 8),
                  ),
                ]
              : null,
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected
                ? ThemeManager.buttonDarkTextColor
                : ThemeManager.authMutedTextColor,
            fontSize: 12.sp,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
    );
  }
}
