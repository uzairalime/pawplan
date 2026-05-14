import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pawplan/core/base/base_controller.dart';
import 'package:pawplan/core/navigation/navigation_helper.dart';
import 'package:pawplan/core/navigation/routes.dart';

class TrainingTask {
  final String title;
  final String duration;
  final String difficulty;
  final IconData icon;

  const TrainingTask({
    required this.title,
    required this.duration,
    required this.difficulty,
    required this.icon,
  });
}

class CommunityActivity {
  final String dogName;
  final String activity;
  final IconData icon;

  const CommunityActivity({
    required this.dogName,
    required this.activity,
    required this.icon,
  });
}

class LeaderboardEntry {
  final String rank;
  final String dogName;
  final String score;

  const LeaderboardEntry({
    required this.rank,
    required this.dogName,
    required this.score,
  });
}

class TrainingLecture {
  final String title;
  final String category;
  final String duration;
  final String level;
  final String description;
  final double progress;
  final IconData icon;
  final Color imageColor;

  const TrainingLecture({
    required this.title,
    required this.category,
    required this.duration,
    required this.level,
    required this.description,
    required this.progress,
    required this.icon,
    required this.imageColor,
  });
}

class HomeController extends BaseController {
  static const List<String> defaultLectureCategories = [
    'All',
    'Basic Obedience',
    'Behavior',
    'Leash',
  ];

  static const List<TrainingLecture> defaultLectures = [
    TrainingLecture(
      title: 'Sit & Stay Fundamentals',
      category: 'Basic Obedience',
      duration: '15 min',
      level: 'Beginner',
      description: 'The core building blocks for every well-behaved pup.',
      progress: 0.85,
      icon: Icons.pets_rounded,
      imageColor: Color(0xFF4A2A21),
    ),
    TrainingLecture(
      title: 'Loose Leash Walking',
      category: 'Leash',
      duration: '20 min',
      level: 'Easy',
      description: 'Enjoy peaceful strolls without pulling or tugging.',
      progress: 0.40,
      icon: Icons.directions_walk_rounded,
      imageColor: Color(0xFF6E8B3D),
    ),
    TrainingLecture(
      title: 'Mastering Excessive Barking',
      category: 'Behavior',
      duration: '35 min',
      level: 'Calm',
      description: 'Learn root causes and gentle techniques to quiet noise.',
      progress: 0.10,
      icon: Icons.volume_off_rounded,
      imageColor: Color(0xFF7B3F2A),
    ),
    TrainingLecture(
      title: 'Recall That Works',
      category: 'Basic Obedience',
      duration: '18 min',
      level: 'Intermediate',
      description: 'Build a reliable come-back cue around distractions.',
      progress: 0.20,
      icon: Icons.keyboard_return_rounded,
      imageColor: Color(0xFF8E7D68),
    ),
    TrainingLecture(
      title: 'Calm Crate Routine',
      category: 'Behavior',
      duration: '14 min',
      level: 'Easy',
      description: 'Make crate time predictable, safe, and relaxed.',
      progress: 0.55,
      icon: Icons.home_rounded,
      imageColor: Color(0xFF5D4037),
    ),
  ];

  final RxBool hasCompletedToday = false.obs;
  final RxBool hasResumeLesson = false.obs;
  final RxInt selectedTabIndex = 0.obs;
  final RxInt selectedLectureCategoryIndex = 0.obs;

  final List<TrainingTask> todayTasks = const [
    TrainingTask(
      title: 'Loose Leash Basics',
      duration: '8 min',
      difficulty: 'Easy',
      icon: Icons.directions_walk_rounded,
    ),
    TrainingTask(
      title: 'Sit and Stay',
      duration: '6 min',
      difficulty: 'Beginner',
      icon: Icons.pets_rounded,
    ),
    TrainingTask(
      title: 'Recall Practice',
      duration: '10 min',
      difficulty: 'Medium',
      icon: Icons.keyboard_return_rounded,
    ),
  ];

  final List<CommunityActivity> communityActivities = const [
    CommunityActivity(
      dogName: 'Max',
      activity: 'reached a 5-day streak',
      icon: Icons.local_fire_department_rounded,
    ),
    CommunityActivity(
      dogName: 'Luna',
      activity: 'finished leash training',
      icon: Icons.emoji_events_rounded,
    ),
  ];

  final List<LeaderboardEntry> leaderboard = const [
    LeaderboardEntry(rank: '1', dogName: 'Rocky', score: '1,240 XP'),
    LeaderboardEntry(rank: '2', dogName: 'Bruno', score: '1,110 XP'),
    LeaderboardEntry(rank: '3', dogName: 'Bella', score: '980 XP'),
  ];

  final List<String> lectureCategories = defaultLectureCategories;

  final List<TrainingLecture> lectures = defaultLectures;

  List<TrainingLecture> get filteredLectures {
    final String selectedCategory =
        lectureCategories[selectedLectureCategoryIndex.value];

    if (selectedCategory == 'All') {
      return lectures;
    }

    return lectures
        .where((lecture) => lecture.category == selectedCategory)
        .toList();
  }

  List<TrainingLecture> get previewLectures =>
      filteredLectures.take(3).toList();

  void continueTraining() {}

  void startTask(TrainingTask task) {}

  void resumeLesson() {}

  void startLecture(TrainingLecture lecture) {
    NavigationHelper.navigateTo(
      Routes.trainingDetailsScreen,
      arguments: lecture,
    );
  }

  void viewAllLectures() {
    NavigationHelper.navigateTo(Routes.trainingLibraryScreen);
  }

  void selectLectureCategory(int index) {
    selectedLectureCategoryIndex.value = index;
  }

  void openProfile() {}

  void openCommunity() {}

  void selectTab(int index) {
    selectedTabIndex.value = index;
    if (index == 1) {
      NavigationHelper.navigateTo(Routes.feedsScreen);
    } else if (index == 2) {
      NavigationHelper.navigateTo(Routes.dashboardScreen);
    }
  }
}
