import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pawplan/core/app_assets/assets.gen.dart';
import 'package:pawplan/core/navigation/routes.dart';
import 'package:pawplan/core/theme/theme_manager.dart';
import 'package:pawplan/screens/common/base_scaffold.dart';
import 'package:pawplan/screens/common/custom_text_button.dart';
import 'package:pawplan/screens/home/components/training_lecture_card.dart';
import 'package:pawplan/screens/home/controller/home_controller.dart';

class HomeScreen extends StatelessWidget {
  static const String routeName = Routes.home;

  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeController controller = Get.find<HomeController>();

    return BaseScaffold(
      backgroundColor: ThemeManager.authBackgroundMiddle,
      bottomNavigationBar: _HomeBottomNav(controller: controller),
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
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(20.w, 18.h, 20.w, 100.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _Header(onAvatarTap: controller.openProfile),
                SizedBox(height: 18.h),
                _DogSummaryCard(onContinue: controller.continueTraining),
                SizedBox(height: 22.h),
                _TodayTrainingSection(controller: controller),
                SizedBox(height: 18.h),
                Obx(
                  () => controller.hasResumeLesson.value
                      ? _ResumeCard(onResume: controller.resumeLesson)
                      : _TrainingLecturesSection(controller: controller),
                ),
                SizedBox(height: 18.h),
                const _StreakCard(),
                SizedBox(height: 18.h),
                const _QuickActions(),
                SizedBox(height: 18.h),
                const _TipCard(),
                SizedBox(height: 18.h),
                _CommunityPreview(
                  activities: controller.communityActivities,
                  onViewCommunity: controller.openCommunity,
                ),
                SizedBox(height: 18.h),
                _Leaderboard(entries: controller.leaderboard),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  final VoidCallback onAvatarTap;

  const _Header({required this.onAvatarTap});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Container(
              width: 34.w,
              height: 34.w,
              decoration: const BoxDecoration(
                color: ThemeManager.authInputFillColor,
                shape: BoxShape.circle,
              ),
              padding: EdgeInsets.all(7.w),
              child: Assets.images.pngIcons.buzzyIcon.image(
                fit: BoxFit.contain,
              ),
            ),
            SizedBox(width: 8.w),
            Expanded(
              child: Text(
                'Pawsitive Growth',
                style: TextStyle(
                  color: ThemeManager.buttonPrimaryColor,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            Container(
              width: 34.w,
              height: 34.w,
              decoration: BoxDecoration(
                color: ThemeManager.whiteColor,
                shape: BoxShape.circle,
                border: Border.all(color: ThemeManager.authDividerColor),
              ),
              child: Icon(
                Icons.notifications_rounded,
                color: ThemeManager.primaryColor,
                size: 18.sp,
              ),
            ),
          ],
        ),
        SizedBox(height: 22.h),
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'WELCOME BACK',
                    style: TextStyle(
                      color: ThemeManager.buttonPrimaryColor,
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    "Good Morning,\nBruno's Parent",
                    style: TextStyle(
                      color: ThemeManager.authTitleColor,
                      fontSize: 25.sp,
                      fontWeight: FontWeight.w800,
                      height: 1.05,
                    ),
                  ),
                ],
              ),
            ),
            GestureDetector(
              onTap: onAvatarTap,
              child: Container(
                width: 54.w,
                height: 54.w,
                decoration: BoxDecoration(
                  color: ThemeManager.whiteColor,
                  shape: BoxShape.circle,
                  border: Border.all(color: ThemeManager.authDividerColor),
                ),
                padding: EdgeInsets.all(9.w),
                child: Assets.images.pngIcons.buzzyIcon.image(
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _DogSummaryCard extends StatelessWidget {
  final VoidCallback onContinue;

  const _DogSummaryCard({required this.onContinue});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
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
          Row(
            children: [
              Container(
                width: 82.w,
                height: 82.w,
                decoration: const BoxDecoration(
                  color: ThemeManager.authInputFillColor,
                  shape: BoxShape.circle,
                ),
                padding: EdgeInsets.all(17.w),
                child: Assets.images.pngIcons.buzzyIcon.image(
                  fit: BoxFit.contain,
                ),
              ),
              SizedBox(width: 14.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Bruno',
                      style: TextStyle(
                        color: ThemeManager.authTitleColor,
                        fontSize: 22.sp,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    SizedBox(height: 5.h),
                    Text(
                      'Golden Retriever • 2 years',
                      style: TextStyle(
                        color: ThemeManager.authMutedTextColor,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Row(
                      children: [
                        const _DogTag(label: 'Puppy'),
                        SizedBox(width: 6.w),
                        const _DogTag(label: 'Active'),
                      ],
                    ),
                    SizedBox(height: 12.h),
                    Row(
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(999.r),
                            child: LinearProgressIndicator(
                              value: 0.42,
                              minHeight: 8.h,
                              backgroundColor: ThemeManager.authInputFillColor,
                              valueColor: const AlwaysStoppedAnimation<Color>(
                                ThemeManager.primaryColor,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 10.w),
                        Text(
                          '42%',
                          style: TextStyle(
                            color: ThemeManager.buttonPrimaryColor,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          // SizedBox(height: 16.h),
          // CustomTextButton(
          //   btnText: 'Continue Training',
          //   suffixIconData: Icons.arrow_forward_rounded,
          //   btnOnTap: onContinue,
          // ),
        ],
      ),
    );
  }
}

class _TodayTrainingSection extends StatelessWidget {
  final HomeController controller;

  const _TodayTrainingSection({required this.controller});

  @override
  Widget build(BuildContext context) {
    return _Section(
      title: "Today's Training",
      child: Obx(
        () => controller.hasCompletedToday.value
            ? const _DoneTodayCard()
            : Column(
                children: controller.todayTasks
                    .map(
                      (task) => Padding(
                        padding: EdgeInsets.only(bottom: 10.h),
                        child: _TrainingTaskCard(
                          task: task,
                          onStart: () => controller.startTask(task),
                        ),
                      ),
                    )
                    .toList(),
              ),
      ),
    );
  }
}

class _TrainingTaskCard extends StatelessWidget {
  final TrainingTask task;
  final VoidCallback onStart;

  const _TrainingTaskCard({required this.task, required this.onStart});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: ThemeManager.whiteColor,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: ThemeManager.authDividerColor),
      ),
      child: Row(
        children: [
          Container(
            width: 42.w,
            height: 42.w,
            decoration: BoxDecoration(
              color: ThemeManager.primaryColor.withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Icon(
              task.icon,
              color: ThemeManager.buttonPrimaryColor,
              size: 22.sp,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  task.title,
                  style: TextStyle(
                    color: ThemeManager.authBodyColor,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(height: 5.h),
                Text(
                  '${task.duration} • ${task.difficulty}',
                  style: TextStyle(
                    color: ThemeManager.authMutedTextColor,
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          CustomTextButton(
            btnText: 'Start',
            btnOnTap: onStart,
            shrinkToFit: true,
            height: 34.h,
            borderRadius: 999.r,
            fontSize: 12.sp,
            iconSpacing: 0,
          ),
        ],
      ),
    );
  }
}

class _ResumeCard extends StatelessWidget {
  final VoidCallback onResume;

  const _ResumeCard({required this.onResume});

  @override
  Widget build(BuildContext context) {
    return _Section(
      title: 'Resume Training',
      child: Container(
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: ThemeManager.buttonInvertedColor,
          borderRadius: BorderRadius.circular(18.r),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Last lesson: Recall Practice',
                    style: TextStyle(
                      color: ThemeManager.whiteColor,
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    '65% complete',
                    style: TextStyle(
                      color: ThemeManager.authProgressMutedColor,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            CustomTextButton(
              btnText: 'Resume',
              btnOnTap: onResume,
              shrinkToFit: true,
              height: 36.h,
              borderRadius: 999.r,
              fontSize: 12.sp,
            ),
          ],
        ),
      ),
    );
  }
}

class _TrainingLecturesSection extends StatelessWidget {
  final HomeController controller;

  const _TrainingLecturesSection({required this.controller});

  @override
  Widget build(BuildContext context) {
    return _Section(
      title: 'Training Lectures',
      trailing: CustomTextButton(
        btnText: 'View All',
        btnOnTap: controller.viewAllLectures,
        shrinkToFit: true,
        height: 30.h,
        fontSize: 11.sp,
        borderRadius: 999.r,
        suffixIconData: Icons.arrow_forward_rounded,
        iconSize: 13.sp,
        iconSpacing: 4.w,
        buttonStyleType: ButtonStyleType.secondary,
        elevation: 0,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 36.h,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: controller.lectureCategories.length,
              separatorBuilder: (_, _) => SizedBox(width: 8.w),
              itemBuilder: (context, index) {
                return Obx(
                  () => _CategoryChip(
                    label: controller.lectureCategories[index],
                    isSelected:
                        controller.selectedLectureCategoryIndex.value == index,
                    onTap: () => controller.selectLectureCategory(index),
                  ),
                );
              },
            ),
          ),
          SizedBox(height: 12.h),
          Obx(
            () => Column(
              children: controller.previewLectures
                  .map(
                    (lecture) => Padding(
                      padding: EdgeInsets.only(bottom: 12.h),
                      child: TrainingLectureCard(
                        lecture: lecture,
                        onStart: () => controller.startLecture(lecture),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _CategoryChip({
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
        padding: EdgeInsets.symmetric(horizontal: 14.w),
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

class _StreakCard extends StatelessWidget {
  const _StreakCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: ThemeManager.primaryColor,
        borderRadius: BorderRadius.circular(18.r),
      ),
      child: Row(
        children: [
          Icon(
            Icons.local_fire_department_rounded,
            color: ThemeManager.buttonDarkTextColor,
            size: 34.sp,
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Daily Goal',
                  style: TextStyle(
                    color: ThemeManager.buttonDarkTextColor,
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  '3 Day Streak. Small sessions build calm habits.',
                  style: TextStyle(
                    color: ThemeManager.buttonDarkTextColor.withValues(
                      alpha: 0.78,
                    ),
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickActions extends StatelessWidget {
  const _QuickActions();

  @override
  Widget build(BuildContext context) {
    final actions = [
      (Icons.play_arrow_rounded, 'Start'),
      (Icons.show_chart_rounded, 'Progress'),
      (Icons.flag_rounded, 'Goals'),
      (Icons.lightbulb_rounded, 'Tips'),
    ];

    return _Section(
      title: 'Quick Actions',
      child: Row(
        children: actions
            .map(
              (action) => Expanded(
                child: Padding(
                  padding: EdgeInsets.only(
                    right: action == actions.last ? 0 : 8.w,
                  ),
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 12.h),
                    decoration: BoxDecoration(
                      color: ThemeManager.whiteColor,
                      borderRadius: BorderRadius.circular(14.r),
                      border: Border.all(color: ThemeManager.authDividerColor),
                    ),
                    child: Column(
                      children: [
                        Icon(
                          action.$1,
                          color: ThemeManager.buttonPrimaryColor,
                          size: 22.sp,
                        ),
                        SizedBox(height: 6.h),
                        Text(
                          action.$2,
                          style: TextStyle(
                            color: ThemeManager.authBodyColor,
                            fontSize: 11.sp,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}

class _TipCard extends StatelessWidget {
  const _TipCard();

  @override
  Widget build(BuildContext context) {
    return _Section(
      title: 'Tip of the Day',
      child: Container(
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: ThemeManager.whiteColor,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: ThemeManager.authDividerColor),
        ),
        child: Row(
          children: [
            Icon(
              Icons.lightbulb_rounded,
              color: ThemeManager.primaryColor,
              size: 28.sp,
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Text(
                'Reward immediately after good behavior so Bruno connects the action with praise.',
                style: TextStyle(
                  color: ThemeManager.authBodyColor,
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w600,
                  height: 1.35,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CommunityPreview extends StatelessWidget {
  final List<CommunityActivity> activities;
  final VoidCallback onViewCommunity;

  const _CommunityPreview({
    required this.activities,
    required this.onViewCommunity,
  });

  @override
  Widget build(BuildContext context) {
    return _Section(
      title: 'Community',
      trailing: GestureDetector(
        onTap: onViewCommunity,
        child: Text(
          'View All',
          style: TextStyle(
            color: ThemeManager.buttonPrimaryColor,
            fontSize: 12.sp,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
      child: Column(
        children: activities
            .map(
              (activity) => Container(
                margin: EdgeInsets.only(bottom: 10.h),
                padding: EdgeInsets.all(14.w),
                decoration: BoxDecoration(
                  color: ThemeManager.whiteColor,
                  borderRadius: BorderRadius.circular(14.r),
                  border: Border.all(color: ThemeManager.authDividerColor),
                ),
                child: Row(
                  children: [
                    Icon(
                      activity.icon,
                      color: ThemeManager.primaryColor,
                      size: 24.sp,
                    ),
                    SizedBox(width: 10.w),
                    Expanded(
                      child: Text(
                        '${activity.dogName} ${activity.activity}',
                        style: TextStyle(
                          color: ThemeManager.authBodyColor,
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}

class _DogTag extends StatelessWidget {
  final String label;

  const _DogTag({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: ThemeManager.primaryColor.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(999.r),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: ThemeManager.buttonPrimaryColor,
          fontSize: 10.sp,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}

class _HomeBottomNav extends StatelessWidget {
  final HomeController controller;

  const _HomeBottomNav({required this.controller});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        margin: EdgeInsets.fromLTRB(20.w, 0, 20.w, 12.h),
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: ThemeManager.whiteColor,
          borderRadius: BorderRadius.circular(22.r),
          border: Border.all(color: ThemeManager.authDividerColor),
          boxShadow: const [
            BoxShadow(
              color: Color(0x16000000),
              blurRadius: 24,
              offset: Offset(0, 12),
            ),
          ],
        ),
        child: Obx(
          () => Row(
            children: [
              _NavItem(
                icon: Icons.home_rounded,
                label: 'Home',
                isSelected: controller.selectedTabIndex.value == 0,
                onTap: () => controller.selectTab(0),
              ),
              _NavItem(
                icon: Icons.dynamic_feed_rounded,
                label: 'Feeds',
                isSelected: controller.selectedTabIndex.value == 1,
                onTap: () => controller.selectTab(1),
              ),
              _NavItem(
                icon: Icons.show_chart_rounded,
                label: 'Stats',
                isSelected: controller.selectedTabIndex.value == 2,
                onTap: () => controller.selectTab(2),
              ),
              _NavItem(
                icon: Icons.person_rounded,
                label: 'Profile',
                isSelected: controller.selectedTabIndex.value == 3,
                onTap: () => controller.selectTab(3),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: EdgeInsets.symmetric(vertical: 8.h),
          decoration: BoxDecoration(
            color: isSelected
                ? ThemeManager.primaryColor.withValues(alpha: 0.18)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                color: isSelected
                    ? ThemeManager.buttonPrimaryColor
                    : ThemeManager.authMutedTextColor,
                size: 20.sp,
              ),
              SizedBox(height: 3.h),
              Text(
                label,
                style: TextStyle(
                  color: isSelected
                      ? ThemeManager.buttonPrimaryColor
                      : ThemeManager.authMutedTextColor,
                  fontSize: 10.sp,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Leaderboard extends StatelessWidget {
  final List<LeaderboardEntry> entries;

  const _Leaderboard({required this.entries});

  @override
  Widget build(BuildContext context) {
    return _Section(
      title: 'Leaderboard',
      child: Container(
        padding: EdgeInsets.all(14.w),
        decoration: BoxDecoration(
          color: ThemeManager.whiteColor,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: ThemeManager.authDividerColor),
        ),
        child: Column(
          children: entries
              .map(
                (entry) => Padding(
                  padding: EdgeInsets.symmetric(vertical: 8.h),
                  child: Row(
                    children: [
                      Container(
                        width: 28.w,
                        height: 28.w,
                        alignment: Alignment.center,
                        decoration: const BoxDecoration(
                          color: ThemeManager.authInputFillColor,
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          entry.rank,
                          style: TextStyle(
                            color: ThemeManager.buttonPrimaryColor,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      SizedBox(width: 10.w),
                      Expanded(
                        child: Text(
                          entry.dogName,
                          style: TextStyle(
                            color: ThemeManager.authBodyColor,
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      Text(
                        entry.score,
                        style: TextStyle(
                          color: ThemeManager.authMutedTextColor,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              )
              .toList(),
        ),
      ),
    );
  }
}

class _DoneTodayCard extends StatelessWidget {
  const _DoneTodayCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(18.w),
      decoration: BoxDecoration(
        color: ThemeManager.whiteColor,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: ThemeManager.authDividerColor),
      ),
      child: Center(
        child: Text(
          "You're done for today!",
          style: TextStyle(
            color: ThemeManager.authBodyColor,
            fontSize: 16.sp,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  final String title;
  final Widget child;
  final Widget? trailing;

  const _Section({required this.title, required this.child, this.trailing});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  color: ThemeManager.authTitleColor,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            if (trailing != null) trailing!,
          ],
        ),
        SizedBox(height: 10.h),
        child,
      ],
    );
  }
}
