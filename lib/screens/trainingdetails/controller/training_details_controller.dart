import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pawplan/core/base/base_controller.dart';
import 'package:pawplan/core/navigation/navigation_helper.dart';
import 'package:pawplan/screens/home/controller/home_controller.dart';

class LessonStep {
  final String title;
  final String description;
  final String duration;
  final IconData icon;

  const LessonStep({
    required this.title,
    required this.description,
    required this.duration,
    required this.icon,
  });
}

class LectureComment {
  final String name;
  final String message;
  final String timeAgo;
  final int likes;
  final List<LectureComment> replies;

  const LectureComment({
    required this.name,
    required this.message,
    required this.timeAgo,
    this.likes = 0,
    this.replies = const [],
  });
}

class TrainingDetailsController extends BaseController {
  late final TrainingLecture lecture;
  final TextEditingController commentController = TextEditingController();

  final List<LessonStep> lessonSteps = const [
    LessonStep(
      title: 'Warm-up cue',
      description: 'Set attention and prepare your pup before practice.',
      duration: '3 min',
      icon: Icons.waving_hand_rounded,
    ),
    LessonStep(
      title: 'Guided practice',
      description: 'Follow the main video drill with clear reward timing.',
      duration: '8 min',
      icon: Icons.play_circle_fill_rounded,
    ),
    LessonStep(
      title: 'Real-life repeat',
      description: 'Try the same cue in a normal home or walk moment.',
      duration: '4 min',
      icon: Icons.repeat_rounded,
    ),
  ];

  final RxList<LectureComment> comments = <LectureComment>[
    const LectureComment(
      name: 'Ayesha',
      message: 'This helped Bruno stay focused during evening walks.',
      timeAgo: '2h ago',
      likes: 18,
      replies: [
        LectureComment(
          name: 'Maha',
          message: 'Same here. The first warm-up cue made a big difference.',
          timeAgo: '1h ago',
          likes: 4,
        ),
        LectureComment(
          name: 'You',
          message: 'I tried it after dinner and Bruno was calmer too.',
          timeAgo: '28m ago',
          likes: 2,
        ),
      ],
    ),
    const LectureComment(
      name: 'Sameer',
      message: 'Short and clear. The reward timing tip worked well.',
      timeAgo: 'Yesterday',
      likes: 11,
      replies: [
        LectureComment(
          name: 'Ayesha',
          message: 'Reward timing is the tricky part, but this explained it.',
          timeAgo: '20h ago',
          likes: 3,
        ),
      ],
    ),
  ].obs;

  @override
  void onInit() {
    super.onInit();
    final dynamic argument = Get.arguments;
    lecture = argument is TrainingLecture
        ? argument
        : HomeController.defaultLectures.first;
  }

  void addComment() {
    final String message = commentController.text.trim();
    if (message.isEmpty) {
      return;
    }

    comments.insert(
      0,
      LectureComment(name: 'You', message: message, timeAgo: 'Just now'),
    );
    commentController.clear();
  }

  void startLesson() {}

  void goBack() {
    NavigationHelper.goBack();
  }

  @override
  void onClose() {
    commentController.dispose();
    super.onClose();
  }
}
