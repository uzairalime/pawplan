import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pawplan/core/navigation/routes.dart';
import 'package:pawplan/core/theme/theme_manager.dart';
import 'package:pawplan/screens/common/base_scaffold.dart';
import 'package:pawplan/screens/common/custom_app_bar.dart';
import 'package:pawplan/screens/common/custom_text_button.dart';
import 'package:pawplan/screens/trainingdetails/controller/training_details_controller.dart';

class TrainingDetailsScreen extends StatelessWidget {
  static const String routeName = Routes.trainingDetailsScreen;

  const TrainingDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final TrainingDetailsController controller =
        Get.find<TrainingDetailsController>();

    return BaseScaffold(
      backgroundColor: ThemeManager.authBackgroundMiddle,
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
          padding: EdgeInsets.fromLTRB(20.w, 6.h, 20.w, 24.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomAppBar(
                title: 'Training Details',
                isBackBtn: true,
                compact: true,
                centerTitle: true,
                titleColor: ThemeManager.buttonPrimaryColor,
                backIconColor: ThemeManager.primaryColor,
                showBackButtonCircle: false,
                onBackTap: controller.goBack,
              ),
              SizedBox(height: 22.h),
              _LectureThumbnail(controller: controller),
              SizedBox(height: 20.h),
              _TitleSection(controller: controller),
              SizedBox(height: 18.h),
              CustomTextButton(
                btnText: 'Start Lesson',
                suffixIconData: Icons.arrow_forward_rounded,
                btnOnTap: controller.startLesson,
              ),
              SizedBox(height: 24.h),
              _DescriptionSection(controller: controller),
              SizedBox(height: 18.h),
              _LessonSeries(controller: controller),
              SizedBox(height: 18.h),
              _CommentsSection(controller: controller),
            ],
          ),
        ),
      ),
    );
  }
}

class _LectureThumbnail extends StatelessWidget {
  final TrainingDetailsController controller;

  const _LectureThumbnail({required this.controller});

  @override
  Widget build(BuildContext context) {
    final lecture = controller.lecture;

    return ClipRRect(
      borderRadius: BorderRadius.circular(22.r),
      child: Container(
        height: 220.h,
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              lecture.imageColor,
              lecture.imageColor.withValues(alpha: 0.72),
              ThemeManager.primaryColor.withValues(alpha: 0.42),
            ],
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              right: -22.w,
              bottom: -28.h,
              child: Icon(
                Icons.pets_rounded,
                color: ThemeManager.whiteColor.withValues(alpha: 0.18),
                size: 168.sp,
              ),
            ),
            Center(
              child: Container(
                width: 112.w,
                height: 112.w,
                decoration: BoxDecoration(
                  color: ThemeManager.whiteColor.withValues(alpha: 0.16),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: ThemeManager.whiteColor.withValues(alpha: 0.38),
                    width: 2,
                  ),
                ),
                child: Icon(
                  lecture.icon,
                  color: ThemeManager.whiteColor,
                  size: 58.sp,
                ),
              ),
            ),
            Positioned(
              top: 14.h,
              left: 14.w,
              child: _MetaPill(
                icon: Icons.play_circle_fill_rounded,
                label: lecture.category,
                isLight: true,
              ),
            ),
            Positioned(
              right: 14.w,
              bottom: 14.h,
              child: _MetaPill(
                icon: Icons.access_time_filled_rounded,
                label: lecture.duration,
                isLight: true,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TitleSection extends StatelessWidget {
  final TrainingDetailsController controller;

  const _TitleSection({required this.controller});

  @override
  Widget build(BuildContext context) {
    final lecture = controller.lecture;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          lecture.title,
          style: TextStyle(
            color: ThemeManager.authTitleColor,
            fontSize: 30.sp,
            fontWeight: FontWeight.w900,
            height: 1.05,
          ),
        ),
        SizedBox(height: 12.h),
        Row(
          children: [
            _MetaPill(icon: Icons.school_rounded, label: lecture.level),
            SizedBox(width: 8.w),
            _MetaPill(
              icon: Icons.show_chart_rounded,
              label: '${(lecture.progress * 100).round()}% complete',
            ),
          ],
        ),
      ],
    );
  }
}

class _DescriptionSection extends StatelessWidget {
  final TrainingDetailsController controller;

  const _DescriptionSection({required this.controller});

  @override
  Widget build(BuildContext context) {
    return _DetailsCard(
      title: 'Description',
      child: Text(
        '${controller.lecture.description} This lesson walks you through simple, repeatable steps you can practice at home without making training feel heavy.',
        style: TextStyle(
          color: ThemeManager.authBodyColor,
          fontSize: 13.sp,
          fontWeight: FontWeight.w600,
          height: 1.45,
        ),
      ),
    );
  }
}

class _LessonSeries extends StatelessWidget {
  final TrainingDetailsController controller;

  const _LessonSeries({required this.controller});

  @override
  Widget build(BuildContext context) {
    return _DetailsCard(
      title: 'Lecture Series',
      child: Column(
        children: controller.lessonSteps
            .map(
              (step) => Container(
                margin: EdgeInsets.only(bottom: 12.h),
                padding: EdgeInsets.all(10.w),
                decoration: BoxDecoration(
                  color: ThemeManager.authInputFillColor,
                  borderRadius: BorderRadius.circular(14.r),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _VideoThumbnail(
                      step: step,
                      color: controller.lecture.imageColor,
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            step.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: ThemeManager.authBodyColor,
                              fontSize: 13.sp,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          SizedBox(height: 5.h),
                          Text(
                            step.description,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: ThemeManager.authMutedTextColor,
                              fontSize: 11.sp,
                              fontWeight: FontWeight.w600,
                              height: 1.25,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 8.w),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 8.w,
                        vertical: 5.h,
                      ),
                      decoration: BoxDecoration(
                        color: ThemeManager.whiteColor,
                        borderRadius: BorderRadius.circular(999.r),
                      ),
                      child: Text(
                        step.duration,
                        style: TextStyle(
                          color: ThemeManager.buttonPrimaryColor,
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w800,
                        ),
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

class _VideoThumbnail extends StatelessWidget {
  final LessonStep step;
  final Color color;

  const _VideoThumbnail({required this.step, required this.color});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12.r),
      child: Container(
        width: 78.w,
        height: 62.h,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              color,
              color.withValues(alpha: 0.68),
              ThemeManager.primaryColor.withValues(alpha: 0.42),
            ],
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              right: -9.w,
              bottom: -11.h,
              child: Icon(
                step.icon,
                color: ThemeManager.whiteColor.withValues(alpha: 0.18),
                size: 54.sp,
              ),
            ),
            Center(
              child: Container(
                width: 28.w,
                height: 28.w,
                decoration: BoxDecoration(
                  color: ThemeManager.whiteColor.withValues(alpha: 0.9),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.play_arrow_rounded,
                  color: ThemeManager.buttonPrimaryColor,
                  size: 19.sp,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CommentsSection extends StatelessWidget {
  final TrainingDetailsController controller;

  const _CommentsSection({required this.controller});

  @override
  Widget build(BuildContext context) {
    return _DetailsCard(
      title: 'Comments',
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: controller.commentController,
                  minLines: 1,
                  maxLines: 3,
                  decoration: InputDecoration(
                    hintText: 'Add a comment',
                    hintStyle: TextStyle(
                      color: ThemeManager.authMutedTextColor,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                    ),
                    filled: true,
                    fillColor: ThemeManager.authInputFillColor,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 14.w,
                      vertical: 12.h,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14.r),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 8.w),
              CustomTextButton(
                btnText: 'Post',
                btnOnTap: controller.addComment,
                shrinkToFit: true,
                height: 44.h,
                fontSize: 12.sp,
                borderRadius: 14.r,
              ),
            ],
          ),
          SizedBox(height: 14.h),
          Obx(
            () => Column(
              children: controller.comments
                  .map(
                    (comment) => Padding(
                      padding: EdgeInsets.only(bottom: 12.h),
                      child: _CommentTile(comment: comment),
                    ),
                  )
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class _CommentTile extends StatelessWidget {
  final LectureComment comment;
  final bool isReply;

  const _CommentTile({required this.comment, this.isReply = false});

  @override
  Widget build(BuildContext context) {
    final double avatarSize = isReply ? 28.w : 36.w;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: avatarSize,
              height: avatarSize,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isReply
                    ? ThemeManager.authInputFillColor
                    : ThemeManager.primaryColor,
                shape: BoxShape.circle,
                border: isReply
                    ? Border.all(color: ThemeManager.authDividerColor)
                    : null,
              ),
              child: Text(
                comment.name.characters.first.toUpperCase(),
                style: TextStyle(
                  color: isReply
                      ? ThemeManager.buttonPrimaryColor
                      : ThemeManager.buttonDarkTextColor,
                  fontSize: isReply ? 11.sp : 13.sp,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
            SizedBox(width: 10.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: EdgeInsets.all(isReply ? 10.w : 12.w),
                    decoration: BoxDecoration(
                      color: isReply
                          ? ThemeManager.whiteColor
                          : ThemeManager.authInputFillColor,
                      borderRadius: BorderRadius.circular(14.r),
                      border: isReply
                          ? Border.all(color: ThemeManager.authDividerColor)
                          : null,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                comment.name,
                                style: TextStyle(
                                  color: ThemeManager.authBodyColor,
                                  fontSize: isReply ? 12.sp : 13.sp,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                            Text(
                              comment.timeAgo,
                              style: TextStyle(
                                color: ThemeManager.authMutedTextColor,
                                fontSize: 10.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 5.h),
                        Text(
                          comment.message,
                          style: TextStyle(
                            color: ThemeManager.authBodyColor.withValues(
                              alpha: 0.82,
                            ),
                            fontSize: isReply ? 11.sp : 12.sp,
                            fontWeight: FontWeight.w600,
                            height: 1.35,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 7.h),
                  Padding(
                    padding: EdgeInsets.only(left: 6.w),
                    child: Row(
                      children: [
                        _CommentAction(
                          icon: Icons.favorite_border_rounded,
                          label: '${comment.likes}',
                        ),
                        SizedBox(width: 14.w),
                        const _CommentAction(
                          icon: Icons.reply_rounded,
                          label: 'Reply',
                        ),
                      ],
                    ),
                  ),
                  if (!isReply && comment.replies.isNotEmpty) ...[
                    SizedBox(height: 12.h),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 2.w,
                          height: (comment.replies.length * 72).h,
                          margin: EdgeInsets.only(left: 13.w, right: 13.w),
                          decoration: BoxDecoration(
                            color: ThemeManager.authDividerColor,
                            borderRadius: BorderRadius.circular(999.r),
                          ),
                        ),
                        Expanded(
                          child: Column(
                            children: comment.replies
                                .map(
                                  (reply) => Padding(
                                    padding: EdgeInsets.only(bottom: 10.h),
                                    child: _CommentTile(
                                      comment: reply,
                                      isReply: true,
                                    ),
                                  ),
                                )
                                .toList(),
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _CommentAction extends StatelessWidget {
  final IconData icon;
  final String label;

  const _CommentAction({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: ThemeManager.authMutedTextColor, size: 14.sp),
        SizedBox(width: 4.w),
        Text(
          label,
          style: TextStyle(
            color: ThemeManager.authMutedTextColor,
            fontSize: 11.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class _DetailsCard extends StatelessWidget {
  final String title;
  final Widget child;

  const _DetailsCard({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.w),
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
          Text(
            title,
            style: TextStyle(
              color: ThemeManager.authTitleColor,
              fontSize: 17.sp,
              fontWeight: FontWeight.w800,
            ),
          ),
          SizedBox(height: 12.h),
          child,
        ],
      ),
    );
  }
}

class _MetaPill extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isLight;

  const _MetaPill({
    required this.icon,
    required this.label,
    this.isLight = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 7.h),
      decoration: BoxDecoration(
        color: isLight
            ? ThemeManager.whiteColor
            : ThemeManager.authInputFillColor,
        borderRadius: BorderRadius.circular(999.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: ThemeManager.buttonPrimaryColor, size: 13.sp),
          SizedBox(width: 5.w),
          Text(
            label,
            style: TextStyle(
              color: ThemeManager.authBodyColor,
              fontSize: 11.sp,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}
