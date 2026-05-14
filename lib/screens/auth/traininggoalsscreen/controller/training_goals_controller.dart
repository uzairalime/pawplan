import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pawplan/core/base/base_controller.dart';
import 'package:pawplan/core/navigation/navigation_helper.dart';
import 'package:pawplan/core/navigation/routes.dart';

class TrainingGoalOption {
  final String title;
  final String subtitle;
  final IconData icon;

  const TrainingGoalOption({
    required this.title,
    required this.subtitle,
    required this.icon,
  });
}

class TrainingGoalsController extends BaseController {
  final RxSet<int> selectedGoalIndexes = <int>{0, 3}.obs;

  final List<TrainingGoalOption> goals = const [
    TrainingGoalOption(
      title: 'Potty Training',
      subtitle: 'Foundation level',
      icon: Icons.inventory_2_rounded,
    ),
    TrainingGoalOption(
      title: 'Obedience',
      subtitle: 'Listening skills',
      icon: Icons.settings_voice_rounded,
    ),
    TrainingGoalOption(
      title: 'Leash Walking',
      subtitle: 'No more pulling',
      icon: Icons.directions_walk_rounded,
    ),
    TrainingGoalOption(
      title: 'Socialization',
      subtitle: 'Friendly behavior',
      icon: Icons.groups_rounded,
    ),
    TrainingGoalOption(
      title: 'Fun Tricks',
      subtitle: 'Impressive skills',
      icon: Icons.smart_display_rounded,
    ),
    TrainingGoalOption(
      title: 'Recall',
      subtitle: 'Always coming back',
      icon: Icons.shield_rounded,
    ),
  ];

  void toggleGoal(int index) {
    if (selectedGoalIndexes.contains(index)) {
      selectedGoalIndexes.remove(index);
    } else {
      selectedGoalIndexes.add(index);
    }
    selectedGoalIndexes.refresh();
  }

  void finishSetup() {
    NavigationHelper.removeAllAndNavigateTo(Routes.welcomeScreen);
  }

  void goBack() {
    NavigationHelper.goBack();
  }
}
