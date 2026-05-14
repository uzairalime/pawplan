import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pawplan/core/theme/theme_manager.dart';
import 'package:pawplan/screens/auth/breedselectionscreen/controller/breed_selection_controller.dart';

class BreedCard extends StatelessWidget {
  final BreedOption breed;
  final bool isSelected;
  final VoidCallback onTap;

  const BreedCard({
    super.key,
    required this.breed,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 14.h),
        decoration: BoxDecoration(
          color: ThemeManager.whiteColor,
          borderRadius: BorderRadius.circular(14.r),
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
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 62.w,
              height: 62.w,
              decoration: BoxDecoration(
                color: isSelected
                    ? ThemeManager.primaryColor.withValues(alpha: 0.18)
                    : ThemeManager.authInputFillColor,
                shape: BoxShape.circle,
              ),
              child: Icon(
                breed.icon,
                color: isSelected
                    ? ThemeManager.buttonPrimaryColor
                    : ThemeManager.authBodyColor,
                size: 30.sp,
              ),
            ),
            SizedBox(height: 12.h),
            Text(
              breed.name,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: ThemeManager.authBodyColor,
                fontSize: 13.sp,
                fontWeight: FontWeight.w800,
                height: 1.1,
              ),
            ),
            SizedBox(height: 4.h),
            Text(
              breed.trait,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: ThemeManager.buttonPrimaryColor,
                fontSize: 8.sp,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
