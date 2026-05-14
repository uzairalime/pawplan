import 'package:pawplan/core/app_assets/assets.gen.dart';
import 'package:pawplan/core/theme/theme_manager.dart';
import 'package:pawplan/screens/common/app_text.dart';
import 'package:pawplan/screens/common/svg_asset_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class CustomCheckBox extends StatelessWidget {
  final int checkValue;
  final VoidCallback onTap;
  final Widget? textWidget;
  final String? text;

  const CustomCheckBox({
    super.key,
    required this.checkValue,
    required this.onTap,
    this.textWidget,
    this.text,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: responsiveWidth(20),
            height: responsiveHeight(20),
            decoration: BoxDecoration(
              color: checkValue == 1
                  ? ThemeManager.primaryColor
                  : ThemeManager.whiteColor,
              borderRadius: BorderRadius.circular(responsiveRadius(4)),
              border: Border.all(width: 1, color: ThemeManager.primaryColor),
            ),
            child: checkValue == 1
                ? Center(
                    child: SvgImage(
                      imagePath: Assets.images.svgIcons.tickIcon,
                      size: isTablet()
                          ? responsiveWidth(12)
                          : responsiveHeight(15),
                      color: ThemeManager.gray950,
                    ),
                  )
                : null,
          ),
          SizedBox(width: responsiveWidth(5)),
          textWidget ?? AppText(text: text!.tr()),
        ],
      ),
    );
  }
}
