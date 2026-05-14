import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pawplan/core/base/base_controller.dart';
import 'package:pawplan/core/navigation/navigation_helper.dart';
import 'package:pawplan/core/navigation/routes.dart';

class DashboardMetric {
  final String title;
  final String value;
  final String subtitle;
  final IconData icon;
  final Color color;

  const DashboardMetric({
    required this.title,
    required this.value,
    required this.subtitle,
    required this.icon,
    required this.color,
  });
}

class BadgeProgress {
  final String title;
  final String label;
  final IconData icon;
  final bool isUnlocked;

  const BadgeProgress({
    required this.title,
    required this.label,
    required this.icon,
    required this.isUnlocked,
  });
}

class DashboardController extends BaseController {
  final RxInt selectedTabIndex = 2.obs;

  final List<DashboardMetric> metrics = const [
    DashboardMetric(
      title: 'Current Streak',
      value: '12',
      subtitle: 'days',
      icon: Icons.local_fire_department_rounded,
      color: Color(0xFFFFB300),
    ),
    DashboardMetric(
      title: 'Time Trained',
      value: '8.4',
      subtitle: 'hours',
      icon: Icons.timer_rounded,
      color: Color(0xFF61D66E),
    ),
  ];

  final List<double> weeklyActivity = const [
    0.28,
    0.52,
    0.36,
    0.82,
    0.64,
    0.91,
    0.48,
  ];

  final List<BadgeProgress> badges = const [
    BadgeProgress(
      title: 'Early Bird',
      label: '6 AM',
      icon: Icons.wb_sunny_rounded,
      isUnlocked: true,
    ),
    BadgeProgress(
      title: 'Five Walker',
      label: '5 days',
      icon: Icons.directions_walk_rounded,
      isUnlocked: true,
    ),
    BadgeProgress(
      title: '10 Streak',
      label: '10 days',
      icon: Icons.emoji_events_rounded,
      isUnlocked: true,
    ),
    BadgeProgress(
      title: 'Focus Pro',
      label: 'Locked',
      icon: Icons.lock_rounded,
      isUnlocked: false,
    ),
  ];

  void selectTab(int index) {
    selectedTabIndex.value = index;

    if (index == 0) {
      NavigationHelper.replaceWith(Routes.home);
    } else if (index == 1) {
      NavigationHelper.navigateTo(Routes.feedsScreen);
    }
  }
}
