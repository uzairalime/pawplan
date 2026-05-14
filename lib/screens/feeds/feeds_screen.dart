import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pawplan/core/navigation/routes.dart';
import 'package:pawplan/core/theme/theme_manager.dart';
import 'package:pawplan/screens/common/base_scaffold.dart';
import 'package:pawplan/screens/common/custom_app_bar.dart';
import 'package:pawplan/screens/feeds/controller/feeds_controller.dart';

class FeedsScreen extends StatelessWidget {
  static const String routeName = Routes.feedsScreen;

  const FeedsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final FeedsController controller = Get.find<FeedsController>();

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
                title: 'Feeds',
                isBackBtn: true,
                compact: true,
                centerTitle: true,
                titleColor: ThemeManager.buttonPrimaryColor,
                backIconColor: ThemeManager.primaryColor,
                showBackButtonCircle: false,
                onBackTap: controller.goBack,
              ),
              SizedBox(height: 22.h),
              Text(
                'Pup Community',
                style: TextStyle(
                  color: ThemeManager.authTitleColor,
                  fontSize: 30.sp,
                  fontWeight: FontWeight.w900,
                  height: 1,
                ),
              ),
              SizedBox(height: 7.h),
              Text(
                'Training wins, quick tips, and progress from dog parents.',
                style: TextStyle(
                  color: ThemeManager.authMutedTextColor,
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w600,
                  height: 1.35,
                ),
              ),
              SizedBox(height: 20.h),
              SizedBox(
                height: 38.h,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: controller.filters.length,
                  separatorBuilder: (_, _) => SizedBox(width: 8.w),
                  itemBuilder: (context, index) {
                    return Obx(
                      () => _FeedFilterChip(
                        label: controller.filters[index],
                        isSelected:
                            controller.selectedFilterIndex.value == index,
                        onTap: () => controller.selectFilter(index),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 18.h),
              ...controller.posts.map(
                (post) => Padding(
                  padding: EdgeInsets.only(bottom: 16.h),
                  child: _FeedPostCard(post: post),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FeedFilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _FeedFilterChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected
              ? ThemeManager.primaryColor
              : ThemeManager.whiteColor,
          borderRadius: BorderRadius.circular(999.r),
          border: Border.all(
            color: isSelected
                ? ThemeManager.primaryColor
                : ThemeManager.authDividerColor,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected
                ? ThemeManager.buttonDarkTextColor
                : ThemeManager.authMutedTextColor,
            fontSize: 12.sp,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
    );
  }
}

class _FeedPostCard extends StatelessWidget {
  final FeedPost post;

  const _FeedPostCard({required this.post});

  @override
  Widget build(BuildContext context) {
    return Container(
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
          Padding(
            padding: EdgeInsets.all(14.w),
            child: Row(
              children: [
                Container(
                  width: 42.w,
                  height: 42.w,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(
                    color: ThemeManager.authInputFillColor,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.pets_rounded,
                    color: ThemeManager.buttonPrimaryColor,
                    size: 21.sp,
                  ),
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${post.dogName} with ${post.parentName}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: ThemeManager.authBodyColor,
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      SizedBox(height: 3.h),
                      Text(
                        '${post.badge} • ${post.timeAgo} ago',
                        style: TextStyle(
                          color: ThemeManager.authMutedTextColor,
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.more_horiz_rounded,
                  color: ThemeManager.authMutedTextColor,
                  size: 22.sp,
                ),
              ],
            ),
          ),
          _FeedImage(post: post),
          Padding(
            padding: EdgeInsets.all(14.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    _ActionPill(
                      icon: Icons.favorite_rounded,
                      label: '${post.likes}',
                    ),
                    SizedBox(width: 8.w),
                    _ActionPill(
                      icon: Icons.mode_comment_rounded,
                      label: '${post.comments}',
                    ),
                    const Spacer(),
                    _ActionPill(icon: Icons.bookmark_rounded, label: 'Save'),
                  ],
                ),
                SizedBox(height: 12.h),
                Text(
                  post.caption,
                  style: TextStyle(
                    color: ThemeManager.authBodyColor,
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w600,
                    height: 1.35,
                  ),
                ),
                if (post.commentPreview.isNotEmpty) ...[
                  SizedBox(height: 14.h),
                  _FeedCommentsPreview(post: post),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FeedImage extends StatelessWidget {
  final FeedPost post;

  const _FeedImage({required this.post});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 210.h,
      width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: 14.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            post.imageColor,
            post.imageColor.withValues(alpha: 0.68),
            ThemeManager.primaryColor.withValues(alpha: 0.38),
          ],
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -20.w,
            bottom: -24.h,
            child: Icon(
              Icons.pets_rounded,
              color: ThemeManager.whiteColor.withValues(alpha: 0.18),
              size: 146.sp,
            ),
          ),
          Center(
            child: Icon(post.icon, color: ThemeManager.whiteColor, size: 62.sp),
          ),
          Positioned(
            left: 12.w,
            bottom: 12.h,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 7.h),
              decoration: BoxDecoration(
                color: ThemeManager.primaryColor,
                borderRadius: BorderRadius.circular(999.r),
              ),
              child: Text(
                post.badge,
                style: TextStyle(
                  color: ThemeManager.buttonDarkTextColor,
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FeedCommentsPreview extends StatelessWidget {
  final FeedPost post;

  const _FeedCommentsPreview({required this.post});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: ThemeManager.authInputFillColor,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'Comments',
                style: TextStyle(
                  color: ThemeManager.authBodyColor,
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const Spacer(),
              Text(
                'View all ${post.comments}',
                style: TextStyle(
                  color: ThemeManager.buttonPrimaryColor,
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          ...post.commentPreview.map(
            (comment) => Padding(
              padding: EdgeInsets.only(bottom: 10.h),
              child: _FeedCommentTile(comment: comment),
            ),
          ),
        ],
      ),
    );
  }
}

class _FeedCommentTile extends StatelessWidget {
  final FeedComment comment;
  final bool isReply;

  const _FeedCommentTile({required this.comment, this.isReply = false});

  @override
  Widget build(BuildContext context) {
    final double avatarSize = isReply ? 24.w : 30.w;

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
                    ? ThemeManager.whiteColor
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
                  fontSize: isReply ? 10.sp : 12.sp,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
            SizedBox(width: 9.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(isReply ? 9.w : 10.w),
                    decoration: BoxDecoration(
                      color: ThemeManager.whiteColor,
                      borderRadius: BorderRadius.circular(13.r),
                      border: Border.all(color: ThemeManager.authDividerColor),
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
                                  fontSize: isReply ? 11.sp : 12.sp,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                            ),
                            Text(
                              comment.timeAgo,
                              style: TextStyle(
                                color: ThemeManager.authMutedTextColor,
                                fontSize: 9.sp,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          comment.message,
                          style: TextStyle(
                            color: ThemeManager.authBodyColor.withValues(
                              alpha: 0.82,
                            ),
                            fontSize: isReply ? 10.sp : 11.sp,
                            fontWeight: FontWeight.w600,
                            height: 1.3,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 6.h),
                  Row(
                    children: [
                      _FeedCommentAction(
                        icon: Icons.favorite_border_rounded,
                        label: '${comment.likes}',
                      ),
                      SizedBox(width: 12.w),
                      const _FeedCommentAction(
                        icon: Icons.reply_rounded,
                        label: 'Reply',
                      ),
                    ],
                  ),
                  if (!isReply && comment.replies.isNotEmpty) ...[
                    SizedBox(height: 10.h),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 2.w,
                          height: (comment.replies.length * 62).h,
                          margin: EdgeInsets.only(left: 11.w, right: 12.w),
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
                                    padding: EdgeInsets.only(bottom: 8.h),
                                    child: _FeedCommentTile(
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

class _FeedCommentAction extends StatelessWidget {
  final IconData icon;
  final String label;

  const _FeedCommentAction({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: ThemeManager.authMutedTextColor, size: 13.sp),
        SizedBox(width: 4.w),
        Text(
          label,
          style: TextStyle(
            color: ThemeManager.authMutedTextColor,
            fontSize: 10.sp,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }
}

class _ActionPill extends StatelessWidget {
  final IconData icon;
  final String label;

  const _ActionPill({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 7.h),
      decoration: BoxDecoration(
        color: ThemeManager.authInputFillColor,
        borderRadius: BorderRadius.circular(999.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: ThemeManager.buttonPrimaryColor, size: 15.sp),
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
