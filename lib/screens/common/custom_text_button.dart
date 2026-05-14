import 'package:pawplan/core/theme/theme_manager.dart';
import 'package:pawplan/screens/common/app_text.dart';
import 'package:pawplan/screens/common/svg_asset_image.dart';
import 'package:pawplan/utils/custom_loader.dart';
import 'package:flutter/material.dart';

enum ButtonStyleType {
  primary,
  secondary,
  inverted,
  outlined,
  tertiary,
  disabled,
  logout,
}

class ButtonStyles {
  final Color buttonColor;
  final Color? borderColor;
  final Color? btnTextColor;
  final double borderWidth;

  const ButtonStyles({
    required this.buttonColor,
    this.borderColor,
    this.btnTextColor,
    this.borderWidth = 1,
  });
}

class CustomTextButton extends StatelessWidget {
  final double? width;
  final double? height;
  final double? fontSize;
  final double? iconSize;
  final double iconSpacing;
  final VoidCallback? btnOnTap;
  final String? btnText;
  final Widget? btnTextWidget;
  final String? prefixIcon;
  final IconData? suffixIconData;
  final ButtonStyleType buttonStyleType;
  final bool loading;
  final Color? loaderColor;
  final Widget? loaderWidget;
  final double? borderRadius;
  final bool shrinkToFit;
  final FontWeight? fontWeight;
  final Color? iconColor;
  final double? elevation;
  final Color? shadowColor;

  const CustomTextButton({
    super.key,
    this.width,
    this.height,
    this.fontSize,
    this.iconSize,
    this.iconSpacing = 8,
    this.btnOnTap,
    this.btnText,
    this.btnTextWidget,
    this.prefixIcon,
    this.suffixIconData,
    this.buttonStyleType = ButtonStyleType.primary,
    this.loading = false,
    this.loaderColor,
    this.loaderWidget,
    this.borderRadius,
    this.shrinkToFit = false,
    this.fontWeight,
    this.iconColor,
    this.elevation,
    this.shadowColor,
  });

  ButtonStyles _getButtonStyles(BuildContext context) {
    switch (buttonStyleType) {
      case ButtonStyleType.disabled:
        return const ButtonStyles(
          buttonColor: ThemeManager.grey200,
          btnTextColor: ThemeManager.grey500,
        );
      case ButtonStyleType.outlined:
        return const ButtonStyles(
          buttonColor: Colors.transparent,
          borderColor: ThemeManager.buttonOutlinedBorderColor,
          btnTextColor: ThemeManager.buttonDarkTextColor,
          borderWidth: 2,
        );
      case ButtonStyleType.tertiary:
        return const ButtonStyles(
          buttonColor: ThemeManager.grey50,
          borderColor: ThemeManager.gray100,
          btnTextColor: ThemeManager.yellow950,
        );
      case ButtonStyleType.secondary:
        return const ButtonStyles(
          buttonColor: ThemeManager.buttonSecondaryColor,
          btnTextColor: ThemeManager.buttonDarkTextColor,
        );
      case ButtonStyleType.primary:
        return const ButtonStyles(
          buttonColor: ThemeManager.primaryColor,
          btnTextColor: ThemeManager.buttonDarkTextColor,
        );
      case ButtonStyleType.inverted:
        return const ButtonStyles(
          buttonColor: ThemeManager.buttonInvertedColor,
          btnTextColor: ThemeManager.whiteColor,
        );
      case ButtonStyleType.logout:
        return const ButtonStyles(
          buttonColor: ThemeManager.errorBase,
          btnTextColor: ThemeManager.whiteColor,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final ButtonStyles styles = _getButtonStyles(context);

    final textChild =
        btnTextWidget ??
        AppText(
          text: btnText!,
          fontWeight: fontWeight ?? FontWeight.w800,
          fontSize: fontSize ?? responsiveFontSize(20),
          styleType: TextStyleType.titleMedium,
          color: styles.btnTextColor,
        );

    final contentChild = prefixIcon == null && suffixIconData == null
        ? textChild
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (prefixIcon != null) ...[
                SvgImage(
                  imagePath: prefixIcon!,
                  size: iconSize ?? responsiveWidth(20),
                  color: iconColor ?? styles.btnTextColor,
                ),
                SizedBox(width: iconSpacing),
              ],
              textChild,
              if (suffixIconData != null) ...[
                SizedBox(width: iconSpacing),
                Icon(
                  suffixIconData,
                  size: iconSize ?? responsiveWidth(22),
                  color: iconColor ?? styles.btnTextColor,
                ),
              ],
            ],
          );

    return Container(
      width: shrinkToFit ? null : (width ?? MediaQuery.sizeOf(context).width),
      height:
          height ??
          (isTablet() ? responsiveHeight(55) : responsiveHeight(52)),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(
          borderRadius ??
              (isTablet() ? responsiveRadius(26) : responsiveRadius(26)),
        ),
        border: styles.borderColor != null
            ? Border.all(color: styles.borderColor!, width: styles.borderWidth)
            : null,
      ),
      child: ElevatedButton(
        onPressed: loading ? null : btnOnTap,
        style: ElevatedButton.styleFrom(
          elevation:
              elevation ?? (buttonStyleType == ButtonStyleType.primary ? 8 : 0),
          padding: shrinkToFit
              ? EdgeInsets.symmetric(
                  horizontal: responsiveWidth(8),
                  vertical: responsiveHeight(10),
                )
              : EdgeInsets.zero,
          splashFactory: NoSplash.splashFactory,
          shadowColor:
              shadowColor ??
              (buttonStyleType == ButtonStyleType.primary
                  ? ThemeManager.primaryColor.withValues(alpha: 0.33)
                  : Colors.transparent),
          backgroundColor: styles.buttonColor,
          disabledBackgroundColor: styles.buttonColor,
          foregroundColor: styles.btnTextColor,
          disabledForegroundColor: styles.btnTextColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              borderRadius ??
                  (isTablet() ? responsiveRadius(26) : responsiveRadius(26)),
            ),
            side: styles.borderColor != null
                ? BorderSide(
                    color: styles.borderColor!,
                    width: styles.borderWidth,
                  )
                : BorderSide.none,
          ),
        ),
        child: loading
            ? (loaderWidget ??
                  CustomLoader(color: loaderColor ?? ThemeManager.primaryColor))
            : contentChild,
      ),
    );
  }
}
