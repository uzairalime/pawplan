import 'package:pawplan/core/theme/theme_manager.dart';
import 'package:pawplan/screens/common/app_text.dart';
import 'package:pawplan/screens/common/svg_asset_image.dart';
import 'package:flutter/material.dart';

/// Defines a single action row rendered inside [CustomPopupMenu].
class CustomPopupMenuItemData {
  final String text;
  final String? iconPath;
  final VoidCallback onTap;
  final Widget? trailing;
  final Color? textColor;
  final Color? iconColor;

  const CustomPopupMenuItemData({
    required this.text,
    this.iconPath,
    required this.onTap,
    this.trailing,
    this.textColor,
    this.iconColor,
  });
}

/// Shared popup menu for compact overflow actions with optional SVG icons.
class CustomPopupMenu extends StatelessWidget {
  final String menuIconPath;
  final Color? menuIconColor;
  final double iconSize;
  final double? menuWidth;
  final double horizontalOffset;
  final double verticalOffset;
  final List<CustomPopupMenuItemData> menuItems;
  final bool showDividers;
  final double itemHeight;

  const CustomPopupMenu({
    super.key,
    required this.menuIconPath,
    required this.menuItems,
    this.menuIconColor,
    this.iconSize = 24,
    this.menuWidth,
    this.horizontalOffset = 0,
    this.verticalOffset = 0,
    this.showDividers = false,
    this.itemHeight = 44,
  });

  /// Builds one popup row with label, optional icon, and optional trailing.
  Widget _buildItem(
    BuildContext context,
    CustomPopupMenuItemData item,
    bool isLast,
  ) {
    final Color resolvedTextColor = item.textColor ?? ThemeManager.blackColor;
    final Color resolvedIconColor = item.iconColor ?? resolvedTextColor;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: itemHeight,
          child: Row(
            children: [
              Expanded(
                child: Row(
                  children: [
                    Expanded(
                      child: AppText(
                        text: item.text,
                        fontSize: responsiveFontSize(14),
                        color: resolvedTextColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    if (item.iconPath != null) ...[
                      SvgAssetImage(
                        imagePath: item.iconPath!,
                        size: responsiveWidth(20),
                        color: resolvedIconColor,
                      ),
                    ],
                  ],
                ),
              ),
              if (item.trailing != null) ...[
                SizedBox(width: responsiveWidth(12)),
                item.trailing!,
              ],
            ],
          ),
        ),
        if (!isLast && showDividers)
          const Divider(color: ThemeManager.gray100, height: 1),
      ],
    );
  }

  /// Builds the shared popup menu trigger and menu content.
  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<CustomPopupMenuItemData>(
      onSelected: (item) => item.onTap(),
      color: ThemeManager.whiteColor,
      elevation: 20,
      shadowColor: ThemeManager.blackColor.withValues(alpha: 0.01),
      surfaceTintColor: ThemeManager.whiteColor,
      constraints: BoxConstraints(
        minWidth: menuWidth ?? 160,
        maxWidth: menuWidth ?? 160,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(responsiveRadius(16)),
        side: BorderSide(color: ThemeManager.gray100shade2),
      ),
      offset: Offset(horizontalOffset, verticalOffset),
      padding: EdgeInsets.zero,
      itemBuilder: (context) => menuItems.asMap().entries.map((entry) {
        final int index = entry.key;
        final CustomPopupMenuItemData item = entry.value;
        return PopupMenuItem<CustomPopupMenuItemData>(
          value: item,
          height: itemHeight,
          padding: EdgeInsets.symmetric(
            horizontal: responsiveWidth(20),
            vertical: 0,
          ),
          child: _buildItem(context, item, index == menuItems.length - 1),
        );
      }).toList(),
      child: SizedBox(
        height: iconSize,
        width: iconSize,
        child: SvgAssetImage(
          imagePath: menuIconPath,
          size: iconSize,
          color: menuIconColor,
        ),
      ),
    );
  }
}
