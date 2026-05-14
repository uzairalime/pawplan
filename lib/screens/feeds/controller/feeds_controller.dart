import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pawplan/core/base/base_controller.dart';
import 'package:pawplan/core/navigation/navigation_helper.dart';

class FeedComment {
  final String name;
  final String message;
  final String timeAgo;
  final int likes;
  final List<FeedComment> replies;

  const FeedComment({
    required this.name,
    required this.message,
    required this.timeAgo,
    this.likes = 0,
    this.replies = const [],
  });
}

class FeedPost {
  final String parentName;
  final String dogName;
  final String caption;
  final String timeAgo;
  final String badge;
  final IconData icon;
  final Color imageColor;
  final int likes;
  final int comments;
  final List<FeedComment> commentPreview;

  const FeedPost({
    required this.parentName,
    required this.dogName,
    required this.caption,
    required this.timeAgo,
    required this.badge,
    required this.icon,
    required this.imageColor,
    required this.likes,
    required this.comments,
    this.commentPreview = const [],
  });
}

class FeedsController extends BaseController {
  final RxInt selectedFilterIndex = 0.obs;

  final List<String> filters = const ['All', 'Wins', 'Tips', 'Nearby'];

  final List<FeedPost> posts = const [
    FeedPost(
      parentName: 'Ayesha',
      dogName: 'Bruno',
      caption:
          'Bruno finished his loose leash drill today. Tiny wins, big tail wags.',
      timeAgo: '12 min',
      badge: 'Training Win',
      icon: Icons.directions_walk_rounded,
      imageColor: Color(0xFF6E8B3D),
      likes: 128,
      comments: 18,
      commentPreview: [
        FeedComment(
          name: 'Maha',
          message: 'This is exactly the progress I want with Coco.',
          timeAgo: '8m',
          likes: 6,
          replies: [
            FeedComment(
              name: 'Ayesha',
              message: 'Start with 5 minutes. It gets easier fast.',
              timeAgo: '5m',
              likes: 2,
            ),
          ],
        ),
      ],
    ),
    FeedPost(
      parentName: 'Sameer',
      dogName: 'Max',
      caption:
          'Quick tip: reward the quiet moment before barking starts, not after.',
      timeAgo: '1h',
      badge: 'Coach Tip',
      icon: Icons.lightbulb_rounded,
      imageColor: Color(0xFF4A2A21),
      likes: 94,
      comments: 11,
      commentPreview: [
        FeedComment(
          name: 'Hina',
          message: 'Saving this. I always reward too late.',
          timeAgo: '42m',
          likes: 9,
          replies: [
            FeedComment(
              name: 'Sameer',
              message: 'Same habit here. The quiet-second trick helped.',
              timeAgo: '35m',
              likes: 3,
            ),
          ],
        ),
      ],
    ),
    FeedPost(
      parentName: 'Hina',
      dogName: 'Luna',
      caption: 'Five day streak unlocked. Recall practice finally clicked.',
      timeAgo: '3h',
      badge: 'Streak',
      icon: Icons.local_fire_department_rounded,
      imageColor: Color(0xFFB86A24),
      likes: 210,
      comments: 27,
      commentPreview: [
        FeedComment(
          name: 'Ayesha',
          message: 'Luna is on fire. The streak card is motivating.',
          timeAgo: '2h',
          likes: 14,
          replies: [
            FeedComment(
              name: 'Hina',
              message: 'It really keeps us consistent.',
              timeAgo: '1h',
              likes: 5,
            ),
          ],
        ),
      ],
    ),
  ];

  void selectFilter(int index) {
    selectedFilterIndex.value = index;
  }

  void goBack() {
    NavigationHelper.goBack();
  }
}
