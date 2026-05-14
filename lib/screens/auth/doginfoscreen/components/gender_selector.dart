import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pawplan/core/theme/theme_manager.dart';
import 'package:pawplan/screens/auth/doginfoscreen/controller/dog_info_controller.dart';

class GenderSelector extends StatelessWidget {
  final DogGender selectedGender;
  final ValueChanged<DogGender> onChanged;

  const GenderSelector({
    super.key,
    required this.selectedGender,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50.h,
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: ThemeManager.authInputFillColor,
        borderRadius: BorderRadius.circular(responsiveRadius(10)),
        border: Border.all(color: ThemeManager.authDividerColor),
      ),
      child: Row(
        children: [
          Expanded(
            child: _GenderOption(
              label: 'Male',
              icon: Icons.male_rounded,
              isSelected: selectedGender == DogGender.male,
              onTap: () => onChanged(DogGender.male),
            ),
          ),
          Expanded(
            child: _GenderOption(
              label: 'Female',
              icon: Icons.female_rounded,
              isSelected: selectedGender == DogGender.female,
              onTap: () => onChanged(DogGender.female),
            ),
          ),
        ],
      ),
    );
  }
}

class _GenderOption extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _GenderOption({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 90),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected ? ThemeManager.primaryColor : Colors.transparent,
          borderRadius: BorderRadius.circular(responsiveRadius(10)),
          boxShadow: isSelected
              ? const [
                  BoxShadow(
                    color: Color(0x33FFB300),
                    blurRadius: 16,
                    offset: Offset(0, 6),
                  ),
                ]
              : null,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: isSelected
                  ? ThemeManager.buttonDarkTextColor
                  : ThemeManager.authMutedTextColor,
              size: 24.sp,
            ),
            SizedBox(width: 8.w),
            Text(
              label,
              style: TextStyle(
                color: isSelected
                    ? ThemeManager.buttonDarkTextColor
                    : ThemeManager.authMutedTextColor,
                fontSize: responsiveFontSize(18),
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
