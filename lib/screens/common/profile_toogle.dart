import 'package:pawplan/core/theme/theme_manager.dart';
import 'package:flutter/material.dart';

class ProfileToggleSwitch extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;

  const ProfileToggleSwitch({
    super.key,
    required this.value,
    required this.onChanged,
  });

  /// Builds a custom animated toggle styled to match the profile sheet design.
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged(!value),
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        width: responsiveWidth(44),
        height: responsiveHeight(26),
        padding: EdgeInsets.symmetric(
          horizontal: responsiveWidth(3),
          vertical: responsiveHeight(3),
        ),
        decoration: BoxDecoration(
          color: value ? ThemeManager.hopeGreen : ThemeManager.gray100,
          borderRadius: BorderRadius.circular(999),
        ),
        child: AnimatedAlign(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOut,
          alignment: value ? Alignment.centerRight : Alignment.centerLeft,
          child: Container(
            width: responsiveWidth(22),
            height: responsiveHeight(22),
            decoration: BoxDecoration(
              color: ThemeManager.whiteColor,
              shape: BoxShape.circle,
            ),
          ),
        ),
      ),
    );
  }
}
