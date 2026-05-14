import 'package:flutter/material.dart';

class StudentAcademicsCardUiModel {
  final String title;
  final String subtitle;
  final String btnText;
  final String imagePath;
  final bool isGreen;
  final bool isPurple;
  final bool isOrange;
  final VoidCallback onTap;

  const StudentAcademicsCardUiModel({
    required this.title,
    required this.subtitle,
    required this.btnText,
    required this.imagePath,
    required this.onTap,
    this.isGreen = true,
    this.isPurple = false,
    this.isOrange = false,
  });
}
