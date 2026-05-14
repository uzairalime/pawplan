import 'package:pawplan/core/theme/theme_manager.dart';
import 'package:pawplan/screens/common/app_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Defines one badge displayed inside [BadgesStackPreview].
class BadgePreviewItem {
  final String label;
  final Color backgroundColor;
  final Color textColor;

  const BadgePreviewItem({
    required this.label,
    required this.backgroundColor,
    this.textColor = ThemeManager.blackColor,
  });
}

/// Shared stacked badge preview with optional trailing overflow badge.
class BadgesStackPreview extends StatelessWidget {
  final List<BadgePreviewItem> items;
  final int overflowCount;
  final double badgeSize;
  final double overlapOffset;
  final Color overflowBackgroundColor;
  final Color overflowTextColor;
  final double borderWidth;
  final Color borderColor;

  const BadgesStackPreview({
    super.key,
    required this.items,
    this.overflowCount = 0,
    this.badgeSize = 20,
    this.overlapOffset = 16,
    this.overflowBackgroundColor = const Color(0xFFF7F3FC),
    this.overflowTextColor = ThemeManager.blackColor,
    this.borderWidth = 1.5,
    this.borderColor = ThemeManager.whiteColor,
  });

  /// Computes the total width needed for the visible stacked badges.
  double _stackWidth() {
    if (items.isEmpty && overflowCount <= 0) {
      return 0;
    }

    final int totalVisibleBadges = items.length + (overflowCount > 0 ? 1 : 0);
    final double overflowWidth = overflowCount > 9
        ? badgeSize.w + 10.w
        : badgeSize.w;

    if (overflowCount > 0) {
      return ((totalVisibleBadges - 1) * overlapOffset.w) + overflowWidth;
    }

    return ((totalVisibleBadges - 1) * overlapOffset.w) + badgeSize.w;
  }

  /// Builds one stacked badge with either fixed or adaptive width.
  Widget _buildBadge({
    required double left,
    required String label,
    required Color backgroundColor,
    required Color textColor,
    bool adaptiveWidth = false,
  }) {
    final double minWidth = adaptiveWidth ? badgeSize.w + 4.w : badgeSize.w;

    return Positioned(
      left: left.w,
      child: Container(
        constraints: BoxConstraints(minWidth: minWidth, minHeight: badgeSize.w),
        height: badgeSize.w,
        padding: EdgeInsets.symmetric(horizontal: adaptiveWidth ? 4.w : 0),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(999.r),
          border: Border.all(color: borderColor, width: borderWidth),
        ),
        alignment: Alignment.center,
        child: AppText(
          text: label,
          fontSize: 10.sp,
          fontWeight: FontWeight.w600,
          color: textColor,
          textAlign: TextAlign.center,
        ),
      ),
    );
  }

  /// Builds the stacked badge preview.
  @override
  Widget build(BuildContext context) {
    if (items.isEmpty && overflowCount <= 0) {
      return const SizedBox.shrink();
    }

    final List<Widget> badges = List<Widget>.generate(items.length, (index) {
      final BadgePreviewItem item = items[index];
      return _buildBadge(
        left: index * overlapOffset,
        label: item.label,
        backgroundColor: item.backgroundColor,
        textColor: item.textColor,
      );
    });

    if (overflowCount > 0) {
      badges.add(
        _buildBadge(
          left: items.length * overlapOffset,
          label: '+$overflowCount',
          backgroundColor: overflowBackgroundColor,
          textColor: overflowTextColor,
          adaptiveWidth: true,
        ),
      );
    }

    return SizedBox(
      width: _stackWidth(),
      height: badgeSize.h,
      child: Stack(children: badges),
    );
  }
}
