import 'package:pawplan/core/theme/theme_manager.dart';
import 'package:pawplan/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomCardWidget extends StatelessWidget {
  final Widget child;
  final double? height;
  final double? verticalPadding;
  final EdgeInsetsGeometry? margin;
  final EdgeInsetsGeometry? padding;
  final bool showShadow;

  const CustomCardWidget({
    super.key,
    required this.child,
    this.height,
    this.verticalPadding,
    this.margin,
    this.padding,
    this.showShadow = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: displayWidth(context),
      height: height,
      padding:
          padding ??
          EdgeInsets.symmetric(
            horizontal: 16.w,
            vertical: verticalPadding ?? 16.h,
          ),
      margin: margin,
      decoration: BoxDecoration(
        color: ThemeManager.whiteColor,
        borderRadius: BorderRadius.circular(30),
        boxShadow: showShadow
            ? const [
                BoxShadow(
                  blurRadius: 70,
                  offset: Offset(0, 0),
                  spreadRadius: 0,
                  color: ThemeManager.primaryColor,
                ),
              ]
            : [],
      ),
      child: child,
    );
  }
}
