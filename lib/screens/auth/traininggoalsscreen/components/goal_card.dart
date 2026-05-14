import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pawplan/core/theme/theme_manager.dart';
import 'package:pawplan/screens/auth/traininggoalsscreen/controller/training_goals_controller.dart';

class GoalCard extends StatelessWidget {
  final TrainingGoalOption goal;
  final bool isSelected;
  final VoidCallback onTap;

  const GoalCard({
    super.key,
    required this.goal,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: EdgeInsets.all(20.w),
        decoration: BoxDecoration(
          color: ThemeManager.whiteColor,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: isSelected
                ? ThemeManager.primaryColor
                : ThemeManager.authDividerColor,
            width: isSelected ? 2 : 1,
          ),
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
          spacing: 20,
          children: [
            Container(
              width: 34.w,
              height: 34.w,
              decoration: BoxDecoration(
                color: isSelected
                    ? ThemeManager.primaryColor
                    : ThemeManager.authInputFillColor,
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Icon(
                goal.icon,
                color: isSelected
                    ? ThemeManager.buttonDarkTextColor
                    : ThemeManager.authMutedTextColor,
                size: 18.sp,
              ),
            ),
            Text(
              goal.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: ThemeManager.authBodyColor,
                fontSize: 14.sp,
                fontWeight: FontWeight.w800,
              ),
            ),
            Text(
              goal.subtitle,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: ThemeManager.authMutedTextColor,
                fontSize: 11.sp,
                fontWeight: FontWeight.w600,
                height: 1.15,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
