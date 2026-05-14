import 'package:pawplan/core/app_assets/assets.gen.dart';
import 'package:pawplan/core/navigation/navigation_helper.dart';
import 'package:pawplan/core/theme/theme_manager.dart';
import 'package:pawplan/screens/common/app_text.dart';
import 'package:pawplan/screens/common/cache_image/cache_image.dart';
import 'package:pawplan/screens/common/svg_asset_image.dart';
import 'package:pawplan/utils/log.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomAppBar extends StatelessWidget {
  final String title;
  final String? subtitle;
  final String? sectionName;
  final String? subjectName;
  final bool isBackBtn;
  final Widget? leading;
  final Widget? trailing;
  final EdgeInsets? padding;
  final String? btnLabel;
  final String? btnIcon;
  final EdgeInsets? btnPadding;
  final void Function()? onBackTap;
  final VoidCallback? onUploadTap;
  final String? subjectIconPath;
  final String? subjectId;
  final bool isIconInSubtitle;
  final bool centerTitle;
  final bool compact;
  final Color? titleColor;
  final Color? backIconColor;
  final Color? backButtonColor;
  final Color? backButtonBorderColor;
  final double? titleFontSize;
  final FontWeight? titleFontWeight;
  final double? backButtonSize;
  final bool showBackButtonCircle;

  const CustomAppBar({
    super.key,
    required this.title,
    this.subtitle,
    this.sectionName,
    this.subjectName,
    required this.isBackBtn,
    this.leading,
    this.trailing,
    this.padding,
    this.onBackTap,
    this.onUploadTap,
    this.btnLabel,
    this.btnIcon,
    this.btnPadding,
    this.subjectIconPath,
    this.subjectId,
    this.isIconInSubtitle = false,
    this.centerTitle = false,
    this.compact = false,
    this.titleColor,
    this.backIconColor,
    this.backButtonColor,
    this.backButtonBorderColor,
    this.titleFontSize,
    this.titleFontWeight,
    this.backButtonSize,
    this.showBackButtonCircle = true,
  });

  @override
  /// Builds a reusable page header with optional back button and action.
  Widget build(BuildContext context) {
    final double leadingSize =
        backButtonSize ??
        (compact
            ? responsiveHeight(24)
            : (isTablet() ? responsiveHeight(48) : responsiveHeight(48)));

    return Container(
      padding:
          padding ??
          EdgeInsets.only(
            top: compact
                ? responsiveHeight(18)
                : (isTablet() ? responsiveHeight(20) : responsiveHeight(16)),
          ),
      margin: isTablet() && !compact
          ? EdgeInsets.only(top: responsiveHeight(15))
          : null,
      child: Row(
        children: [
          // back button
          if (isBackBtn) ...[
            InkWell(
              onTap: onBackTap ?? () => NavigationHelper.goBack(),
              borderRadius: BorderRadius.circular(ThemeManager.circularRadius),
              child: SizedBox(
                width: leadingSize,
                height: leadingSize,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: showBackButtonCircle
                        ? backButtonColor ?? ThemeManager.whiteColor
                        : Colors.transparent,
                    border: showBackButtonCircle
                        ? Border.all(
                            color:
                                backButtonBorderColor ?? ThemeManager.gray100,
                          )
                        : null,
                  ),
                  child: Center(
                    child: Icon(
                      Icons.arrow_back_rounded,
                      color: backIconColor ?? ThemeManager.primaryColor,
                      size: compact ? 20.sp : (isTablet() ? 20 : 24),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(
              width: compact ? responsiveWidth(8) : responsiveWidth(12),
            ),
          ] else if (centerTitle) ...[
            SizedBox(width: leadingSize),
            SizedBox(
              width: compact ? responsiveWidth(8) : responsiveWidth(12),
            ),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: centerTitle
                  ? CrossAxisAlignment.center
                  : CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: centerTitle
                      ? MainAxisAlignment.center
                      : MainAxisAlignment.start,
                  children: [
                    if (subjectIconPath != null &&
                        subjectIconPath!.isNotEmpty &&
                        !isIconInSubtitle) ...[
                      if (subjectIconPath!.startsWith('http') &&
                          !subjectIconPath!.contains('.svg'))
                        CachedImage(
                          imageUrl: subjectIconPath!,
                          width: responsiveWidth(24),
                          height: responsiveHeight(24),
                          placeholderPath:
                              Assets.images.pngIcons.defaultSubject.path,
                          cacheKey: subjectId,
                        )
                      else
                        SvgAssetImage(
                          imagePath: subjectIconPath!,
                          size: responsiveWidth(24),
                        ),
                      SizedBox(width: responsiveWidth(2)),
                    ],
                    Expanded(
                      child: AppText(
                        text: title,
                        fontSize:
                            titleFontSize ??
                            (compact
                                ? responsiveFontSize(12)
                                : responsiveFontSize(20)),
                        fontWeight:
                            titleFontWeight ??
                            (compact ? FontWeight.w800 : FontWeight.w400),
                        color:
                            titleColor ??
                            (compact
                                ? ThemeManager.secondaryColor
                                : ThemeManager.blackColor),
                        textAlign: centerTitle
                            ? TextAlign.center
                            : TextAlign.start,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                if (sectionName != null &&
                    subjectName != null &&
                    isIconInSubtitle) ...[
                  SizedBox(height: responsiveHeight(8)),

                  Row(
                    children: [
                      AppText(
                        text: "$sectionName - ",
                        fontSize: responsiveFontSize(16),
                        fontWeight: FontWeight.w400,
                        color: ThemeManager.gray600,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      CachedImage(
                        imageUrl:
                            subjectIconPath ??
                            Assets.images.pngIcons.defaultSubject.path,
                        width: responsiveWidth(16),
                        height: responsiveHeight(16),
                        placeholderPath:
                            Assets.images.pngIcons.defaultSubject.path,
                        cacheKey: subjectId,
                      ),
                      Expanded(
                        child: AppText(
                          text: " $subjectName",
                          fontSize: responsiveFontSize(16),
                          fontWeight: FontWeight.w400,
                          color: ThemeManager.gray600,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
                if (subtitle != null) ...[
                  SizedBox(height: responsiveHeight(8)),
                  AppText(
                    text: subtitle!,
                    fontSize: responsiveFontSize(16),
                    fontWeight: FontWeight.w400,
                    color: ThemeManager.gray600,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ],
            ),
          ),
          if (centerTitle) ...[
            SizedBox(
              width: compact ? responsiveWidth(8) : responsiveWidth(12),
            ),
            SizedBox(width: leadingSize),
          ],
          if (onUploadTap != null)
            _UploadHeaderButton(
              label: btnLabel ?? 'Upload',
              icon: btnIcon,
              padding: btnPadding,
              onTap: onUploadTap ?? () => Log.info("Upload tapped"),
            ),
        ],
      ),
    );
  }
}

class _UploadHeaderButton extends StatelessWidget {
  final String label;
  final String? icon;
  final EdgeInsets? padding;
  final VoidCallback onTap;

  const _UploadHeaderButton({
    this.label = "Upload",
    this.icon,
    required this.onTap,
    this.padding,
  });

  @override
  /// Builds the compact upload/action button shown on the right side of the header.
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(responsiveRadius(14)),
        child: Ink(
          padding:
              padding ??
              EdgeInsets.symmetric(
                horizontal: responsiveWidth(16),
                vertical: responsiveHeight(10),
              ),
          decoration: BoxDecoration(
            color: ThemeManager.blackColor,
            borderRadius: BorderRadius.circular(responsiveRadius(14)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SvgAssetImage(
                imagePath: icon ?? Assets.images.svgIcons.uploadIcon,
                size: 20,
                color: ThemeManager.whiteColor,
              ),
              SizedBox(width: responsiveWidth(8)),
              AppText(
                text: label,
                fontSize: responsiveFontSize(14),
                color: ThemeManager.whiteColor,
                fontWeight: FontWeight.w500,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
