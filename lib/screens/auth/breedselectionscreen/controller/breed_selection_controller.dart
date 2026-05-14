import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pawplan/core/base/base_controller.dart';
import 'package:pawplan/core/navigation/navigation_helper.dart';
import 'package:pawplan/core/navigation/routes.dart';

class BreedOption {
  final String name;
  final String trait;
  final IconData icon;

  const BreedOption({
    required this.name,
    required this.trait,
    required this.icon,
  });
}

class BreedSelectionController extends BaseController {
  final TextEditingController searchController = TextEditingController();
  final RxInt selectedBreedIndex = 0.obs;

  final List<BreedOption> breeds = const [
    BreedOption(
      name: 'Golden\nRetriever',
      trait: 'VERY ACTIVE',
      icon: Icons.pets_rounded,
    ),
    BreedOption(name: 'Frenchie', trait: 'CHILL', icon: Icons.cruelty_free),
    BreedOption(
      name: 'Border Collie',
      trait: 'HIGH ENERGY',
      icon: Icons.directions_run_rounded,
    ),
    BreedOption(
      name: 'Poodle',
      trait: 'SMART & LOYAL',
      icon: Icons.auto_awesome_rounded,
    ),
    BreedOption(
      name: 'Dachshund',
      trait: 'CURIOUS',
      icon: Icons.explore_rounded,
    ),
    BreedOption(
      name: 'Other / Mixed',
      trait: 'TELL US MORE',
      icon: Icons.question_mark_rounded,
    ),
  ];

  void selectBreed(int index) {
    selectedBreedIndex.value = index;
  }

  void goNext() {
    NavigationHelper.navigateTo(Routes.trainingGoalsScreen);
  }

  void goBack() {
    NavigationHelper.goBack();
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
