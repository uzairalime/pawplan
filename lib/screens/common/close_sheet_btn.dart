import 'package:pawplan/core/app_assets/assets.gen.dart';
import 'package:pawplan/core/theme/theme_manager.dart';
import 'package:pawplan/screens/common/svg_asset_image.dart';
import 'package:flutter/material.dart';

class CloseSheetButton extends StatelessWidget {
  final double? size;
  final Color? iconColor ;
  final VoidCallback? onTap;

   const CloseSheetButton({super.key,this.iconColor, this.size, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(responsiveRadius(12)),
      child: Opacity(
        opacity: onTap == null ? 0.45 : 1,
        child: Container(
          width: size ?? responsiveHeight(36),
          height: size ?? responsiveHeight(36),
          decoration: BoxDecoration(
            color: ThemeManager.whiteColor,
            borderRadius: BorderRadius.circular(responsiveRadius(12)),
          ),
          child: Center(
            child: SvgAssetImage(
              imagePath: Assets.images.svgIcons.crossIcon,
              size: 20,
              color: iconColor?? ThemeManager.blackColor,
            ),
          ),
        ),
      ),
    );
  }
}
