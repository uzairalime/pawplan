import 'package:pawplan/core/theme/theme_manager.dart';
import 'package:pawplan/screens/common/app_text.dart';
import 'package:flutter/material.dart';

class EmptyStateCard extends StatelessWidget {
  final String message;
  final String? assetPath;
  final double? height;
  final double? width;
  final Color? backgroundColor;
  final Color? textColor;
  final EdgeInsetsGeometry? padding;
  final Gradient? backgroundGradient;
  const EmptyStateCard({
    super.key,
    required this.message,
    this.assetPath,
    this.height = 80,
    this.width,
    this.backgroundColor,
    this.textColor,
    this.padding,
    this.backgroundGradient,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height:height,
      padding: padding ?? EdgeInsets.symmetric(
        horizontal: responsiveWidth(30),
        vertical: responsiveHeight(30),
      ),
      width: width ?? double.infinity,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: backgroundColor ?? ThemeManager.blueInfoSoft,
        borderRadius: BorderRadius.circular(responsiveRadius(16)),
        gradient: backgroundGradient,
      ),
      child: AppText(
        text: message,
        fontSize: responsiveFontSize(16),
        color: textColor ?? ThemeManager.purpleTextColor,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}
