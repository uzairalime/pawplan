import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pawplan/core/navigation/routes.dart';
import 'package:pawplan/core/theme/theme_manager.dart';
import 'package:pawplan/screens/common/base_scaffold.dart';
import 'package:pawplan/screens/dashboard/controller/dashboard_controller.dart';

class DashboardScreen extends StatelessWidget {
  static const String routeName = Routes.dashboardScreen;

  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final DashboardController controller = Get.find<DashboardController>();

    return BaseScaffold(
      backgroundColor: ThemeManager.authBackgroundMiddle,
      bottomNavigationBar: _DashboardBottomNav(controller: controller),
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
          padding: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 104.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _DashboardHeader(),
              SizedBox(height: 22.h),
              Row(
                children: controller.metrics
                    .map(
                      (metric) => Expanded(
                        child: Padding(
                          padding: EdgeInsets.only(
                            right: metric == controller.metrics.last ? 0 : 10.w,
                          ),
                          child: _MetricCard(metric: metric),
                        ),
                      ),
                    )
                    .toList(),
              ),
              SizedBox(height: 18.h),
              const _MasteryCard(),
              SizedBox(height: 18.h),
              _WeeklyActivity(controller: controller),
              SizedBox(height: 18.h),
              _BadgesSection(controller: controller),
              SizedBox(height: 18.h),
              const _MotivationCard(),
            ],
          ),
        ),
      ),
    );
  }
}

class _DashboardHeader extends StatelessWidget {
  const _DashboardHeader();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'TRAINING PROGRESS',
                style: TextStyle(
                  color: ThemeManager.buttonPrimaryColor,
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w900,
                ),
              ),
              SizedBox(height: 5.h),
              Text(
                'Stats & Growth',
                style: TextStyle(
                  color: ThemeManager.authTitleColor,
                  fontSize: 30.sp,
                  fontWeight: FontWeight.w900,
                  height: 1,
                ),
              ),
            ],
          ),
        ),
        Container(
          width: 44.w,
          height: 44.w,
          decoration: BoxDecoration(
            color: ThemeManager.whiteColor,
            shape: BoxShape.circle,
            border: Border.all(color: ThemeManager.authDividerColor),
          ),
          child: Icon(
            Icons.notifications_rounded,
            color: ThemeManager.primaryColor,
            size: 21.sp,
          ),
        ),
      ],
    );
  }
}

class _MetricCard extends StatelessWidget {
  final DashboardMetric metric;

  const _MetricCard({required this.metric});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: ThemeManager.whiteColor,
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(color: ThemeManager.authDividerColor),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0FFF9A6A),
            blurRadius: 18,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 34.w,
            height: 34.w,
            decoration: BoxDecoration(
              color: metric.color.withValues(alpha: 0.20),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Icon(metric.icon, color: metric.color, size: 20.sp),
          ),
          SizedBox(height: 14.h),
          Text(
            metric.title.toUpperCase(),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: ThemeManager.authMutedTextColor,
              fontSize: 9.sp,
              fontWeight: FontWeight.w900,
            ),
          ),
          SizedBox(height: 6.h),
          RichText(
            text: TextSpan(
              text: metric.value,
              style: TextStyle(
                color: ThemeManager.authTitleColor,
                fontSize: 26.sp,
                fontWeight: FontWeight.w900,
                fontFamily: ThemeManager.fontFamily,
              ),
              children: [
                TextSpan(
                  text: ' ${metric.subtitle}',
                  style: TextStyle(
                    color: ThemeManager.authMutedTextColor,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w700,
                    fontFamily: ThemeManager.fontFamily,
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

class _MasteryCard extends StatelessWidget {
  const _MasteryCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: ThemeManager.whiteColor,
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(color: ThemeManager.authDividerColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Mastery Level',
                  style: TextStyle(
                    color: ThemeManager.authTitleColor,
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 9.w, vertical: 5.h),
                decoration: BoxDecoration(
                  color: ThemeManager.successSoftGreen,
                  borderRadius: BorderRadius.circular(999.r),
                ),
                child: Text(
                  'TOP 5%',
                  style: TextStyle(
                    color: ThemeManager.successStrongGreen,
                    fontSize: 9.sp,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 5.h),
          Text(
            'Golden Retriever Phase',
            style: TextStyle(
              color: ThemeManager.authMutedTextColor,
              fontSize: 12.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 14.h),
          Row(
            children: [
              Text(
                '84% to Level 15',
                style: TextStyle(
                  color: ThemeManager.authBodyColor,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const Spacer(),
              Text(
                '1,240 / 1,500 XP',
                style: TextStyle(
                  color: ThemeManager.authMutedTextColor,
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          ClipRRect(
            borderRadius: BorderRadius.circular(999.r),
            child: LinearProgressIndicator(
              value: 0.84,
              minHeight: 9.h,
              backgroundColor: ThemeManager.authInputFillColor,
              valueColor: const AlwaysStoppedAnimation<Color>(
                ThemeManager.primaryColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _WeeklyActivity extends StatelessWidget {
  final DashboardController controller;

  const _WeeklyActivity({required this.controller});

  @override
  Widget build(BuildContext context) {
    final labels = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];

    return _SectionCard(
      title: 'Weekly Activity',
      child: SizedBox(
        height: 150.h,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: List.generate(controller.weeklyActivity.length, (index) {
            final value = controller.weeklyActivity[index];

            return Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 4.w),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 240),
                      height: (96 * value).h,
                      width: 18.w,
                      decoration: BoxDecoration(
                        color: index == 5
                            ? ThemeManager.primaryColor
                            : ThemeManager.authInputFillColor,
                        borderRadius: BorderRadius.circular(999.r),
                      ),
                    ),
                    SizedBox(height: 9.h),
                    Text(
                      labels[index],
                      style: TextStyle(
                        color: ThemeManager.authMutedTextColor,
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}

class _BadgesSection extends StatelessWidget {
  final DashboardController controller;

  const _BadgesSection({required this.controller});

  @override
  Widget build(BuildContext context) {
    return _SectionCard(
      title: 'Badges',
      child: Row(
        children: controller.badges
            .map(
              (badge) => Expanded(
                child: Column(
                  children: [
                    Container(
                      width: 48.w,
                      height: 48.w,
                      decoration: BoxDecoration(
                        color: badge.isUnlocked
                            ? ThemeManager.primaryColor.withValues(alpha: 0.20)
                            : ThemeManager.grey100,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: badge.isUnlocked
                              ? ThemeManager.primaryColor
                              : ThemeManager.authDividerColor,
                        ),
                      ),
                      child: Icon(
                        badge.icon,
                        color: badge.isUnlocked
                            ? ThemeManager.buttonPrimaryColor
                            : ThemeManager.authMutedTextColor,
                        size: 22.sp,
                      ),
                    ),
                    SizedBox(height: 7.h),
                    Text(
                      badge.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: ThemeManager.authBodyColor,
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      badge.label,
                      style: TextStyle(
                        color: ThemeManager.authMutedTextColor,
                        fontSize: 9.sp,
                        fontWeight: FontWeight.w700,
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

class _MotivationCard extends StatelessWidget {
  const _MotivationCard();

  @override
  Widget build(BuildContext context) {
    return Container(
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
                  'Keep going, Bruno is doing great!',
                  style: TextStyle(
                    color: ThemeManager.whiteColor,
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w900,
                    height: 1.15,
                  ),
                ),
                SizedBox(height: 7.h),
                Text(
                  'You are only 2 sessions away from the Steady Sit badge.',
                  style: TextStyle(
                    color: ThemeManager.authProgressMutedColor,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w600,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.emoji_events_rounded,
            color: ThemeManager.primaryColor,
            size: 42.sp,
          ),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final String title;
  final Widget child;

  const _SectionCard({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: ThemeManager.whiteColor,
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(color: ThemeManager.authDividerColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              color: ThemeManager.authTitleColor,
              fontSize: 18.sp,
              fontWeight: FontWeight.w900,
            ),
          ),
          SizedBox(height: 14.h),
          child,
        ],
      ),
    );
  }
}

class _DashboardBottomNav extends StatelessWidget {
  final DashboardController controller;

  const _DashboardBottomNav({required this.controller});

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
              _DashboardNavItem(
                icon: Icons.home_rounded,
                label: 'Home',
                isSelected: controller.selectedTabIndex.value == 0,
                onTap: () => controller.selectTab(0),
              ),
              _DashboardNavItem(
                icon: Icons.dynamic_feed_rounded,
                label: 'Feeds',
                isSelected: controller.selectedTabIndex.value == 1,
                onTap: () => controller.selectTab(1),
              ),
              _DashboardNavItem(
                icon: Icons.show_chart_rounded,
                label: 'Stats',
                isSelected: controller.selectedTabIndex.value == 2,
                onTap: () => controller.selectTab(2),
              ),
              _DashboardNavItem(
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

class _DashboardNavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _DashboardNavItem({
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
