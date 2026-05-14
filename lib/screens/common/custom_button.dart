import 'package:pawplan/core/app_assets/assets.gen.dart';
import 'package:pawplan/core/navigation/navigation_helper.dart';
import 'package:pawplan/core/theme/theme_manager.dart';
import 'package:pawplan/screens/common/svg_asset_image.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final VoidCallback? onTap;
  final double? width;
  final double? height;
  final String? btnIcon;
  final double? iconSize;
  final Color? iconColor;
  final bool? showBorder;
  final bool? showRadius;
  final BoxShape? shape;
  final Color? borderColor;

  const CustomButton({
    super.key,
    this.onTap,
    this.width,
    this.height,
    this.btnIcon,
    this.iconSize,
    this.iconColor,
    this.showBorder = true,
    this.showRadius = false,
    this.shape,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap:
          onTap ??
          () {
            FocusScope.of(context).unfocus();
            Future.delayed(const Duration(milliseconds: 300), () {
              NavigationHelper.goBack();
            });
          },
      child: Container(
        width: width ?? responsiveWidth(48),
        height: height ?? responsiveHeight(48),
        padding: EdgeInsets.symmetric(
          horizontal: responsiveWidth(12),
          vertical: responsiveHeight(12),
        ),
        decoration: BoxDecoration(
          shape: shape ?? BoxShape.circle,
          color: ThemeManager.whiteColor,
          borderRadius: showRadius!
              ? BorderRadius.circular(responsiveWidth(100))
              : null,
          border: showBorder!
              ? Border.all(color: borderColor ?? ThemeManager.grey100, width: 1)
              : null,
        ),
        child: Center(
          child: SvgImage(
            imagePath: btnIcon ?? Assets.images.svgIcons.backArrow,
            size: iconSize ??
                (isTablet() ? responsiveWidth(16) : responsiveWidth(24)),
            color: iconColor ?? ThemeManager.gray950,
          ),
        ),
      ),
    );
  }
}
