import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pawplan/core/theme/theme_manager.dart';
import 'package:pawplan/screens/home/controller/home_controller.dart';

class TrainingLectureCard extends StatelessWidget {
  final TrainingLecture lecture;
  final VoidCallback onStart;

  const TrainingLectureCard({
    super.key,
    required this.lecture,
    required this.onStart,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onStart,
      child: Container(
        decoration: BoxDecoration(
          color: ThemeManager.whiteColor,
          borderRadius: BorderRadius.circular(16.r),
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
            _LectureImage(lecture: lecture),
            Padding(
              padding: EdgeInsets.all(14.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    lecture.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: ThemeManager.authBodyColor,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  SizedBox(height: 5.h),
                  Text(
                    lecture.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: ThemeManager.authMutedTextColor,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                      height: 1.25,
                    ),
                  ),
                  SizedBox(height: 12.h),
                  Row(
                    children: [
                      Text(
                        'Progress',
                        style: TextStyle(
                          color: ThemeManager.authBodyColor,
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        '${(lecture.progress * 100).round()}%',
                        style: TextStyle(
                          color: ThemeManager.buttonPrimaryColor,
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 5.h),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(999.r),
                    child: LinearProgressIndicator(
                      value: lecture.progress,
                      minHeight: 7.h,
                      backgroundColor: ThemeManager.grey200,
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        ThemeManager.primaryColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LectureImage extends StatelessWidget {
  final TrainingLecture lecture;

  const _LectureImage({required this.lecture});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
      child: Container(
        height: 132.h,
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              lecture.imageColor,
              lecture.imageColor.withValues(alpha: 0.62),
              ThemeManager.primaryColor.withValues(alpha: 0.36),
            ],
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              right: -16.w,
              bottom: -18.h,
              child: Icon(
                Icons.pets_rounded,
                color: ThemeManager.whiteColor.withValues(alpha: 0.18),
                size: 116.sp,
              ),
            ),
            Center(
              child: Icon(
                lecture.icon,
                color: ThemeManager.whiteColor,
                size: 58.sp,
              ),
            ),
            Positioned(
              top: 10.h,
              right: 10.w,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 9.w, vertical: 5.h),
                decoration: BoxDecoration(
                  color: ThemeManager.whiteColor,
                  borderRadius: BorderRadius.circular(999.r),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.access_time_filled_rounded,
                      color: ThemeManager.buttonPrimaryColor,
                      size: 12.sp,
                    ),
                    SizedBox(width: 4.w),
                    Text(
                      lecture.duration,
                      style: TextStyle(
                        color: ThemeManager.authBodyColor,
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              left: 12.w,
              bottom: 10.h,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 5.h),
                decoration: BoxDecoration(
                  color: ThemeManager.primaryColor,
                  borderRadius: BorderRadius.circular(999.r),
                ),
                child: Text(
                  lecture.category.toUpperCase(),
                  style: TextStyle(
                    color: ThemeManager.buttonDarkTextColor,
                    fontSize: 9.sp,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
