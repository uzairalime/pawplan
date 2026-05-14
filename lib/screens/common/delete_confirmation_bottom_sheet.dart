import 'dart:io';

import 'package:pawplan/core/app_assets/assets.gen.dart';
import 'package:pawplan/core/theme/theme_manager.dart';
import 'package:pawplan/screens/common/app_text.dart';
import 'package:pawplan/screens/common/close_sheet_btn.dart';
import 'package:pawplan/screens/common/custom_text_button.dart';
import 'package:pawplan/screens/common/svg_asset_image.dart';
import 'package:pawplan/utils/extensions.dart';
import 'package:flutter/material.dart';

/// Opens the shared destructive confirmation bottom sheet and invokes the
/// provided delete callback only after the user explicitly confirms.
Future<void> showDeleteConfirmationBottomSheet(
  BuildContext context, {
  required String title,
  required Future<void> Function() onDelete,
  String? message,
  String? highlightedItemName,
  String confirmLabel = 'Delete',
  String cancelLabel = 'Cancel',
}) async {
  await showModalBottomSheet<void>(
    context: context,
    backgroundColor: Colors.transparent,
    useSafeArea: true,
    builder: (sheetContext) => DeleteConfirmationBottomSheet(
      title: title,
      message: message,
      highlightedItemName: highlightedItemName,
      confirmLabel: confirmLabel,
      cancelLabel: cancelLabel,
      onClose: () => Navigator.of(sheetContext).pop(),
      onCancel: () => Navigator.of(sheetContext).pop(),
      onConfirm: () async {
        Navigator.of(sheetContext).pop();
        await onDelete();
      },
    ),
  );
}

/// Shared destructive confirmation sheet for delete flows across the app.
class DeleteConfirmationBottomSheet extends StatelessWidget {
  final String title;
  final String? message;
  final String? highlightedItemName;
  final String confirmLabel;
  final String cancelLabel;
  final VoidCallback onClose;
  final VoidCallback onCancel;
  final VoidCallback onConfirm;

  const DeleteConfirmationBottomSheet({
    super.key,
    required this.title,
    this.message,
    this.highlightedItemName,
    this.confirmLabel = 'Delete',
    this.cancelLabel = 'Cancel',
    required this.onClose,
    required this.onCancel,
    required this.onConfirm,
  });

  /// Builds the contextual delete description with either a plain message or
  /// an emphasized item name matching the existing teacher delete sheet design.
  Widget _buildMessage(BuildContext context) {
    if ((message?.trim().isNotEmpty ?? false) && highlightedItemName == null) {
      return AppText(
        text: message!,
        fontSize: responsiveFontSize(14),
        color: ThemeManager.grey600,
        textAlign: TextAlign.center,
        height: 1.6,
      );
    }

    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        style: ThemeManager.lightTheme.textTheme.bodySmall?.copyWith(
          fontSize: responsiveFontSize(14),
          color: ThemeManager.grey600,
          height: 1.6,
        ),
        children: [
          const TextSpan(text: 'Are you sure you want to delete the\n'),
          TextSpan(
            text: highlightedItemName ?? '',
            style: const TextStyle(
              color: ThemeManager.blackColor,
              fontWeight: FontWeight.w600,
            ),
          ),
          const TextSpan(
            text: '?',
            style: TextStyle(
              color: ThemeManager.blackColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  /// Builds the shared delete confirmation bottom sheet content.
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      bottom: Platform.isAndroid,
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: ThemeManager.whiteColor,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(responsiveRadius(32)),
            topRight: Radius.circular(responsiveRadius(32)),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.fromLTRB(
                responsiveWidth(20),
                responsiveHeight(24),
                responsiveWidth(20),
                responsiveHeight(18),
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(responsiveRadius(32)),
                ),
                gradient: const LinearGradient(
                  colors: ThemeManager.deleteSheetGradient,
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: Align(
                alignment: Alignment.centerRight,
                child: CloseSheetButton(
                  size: responsiveWidth(36),
                  iconColor: ThemeManager.blackColor,
                  onTap: onClose,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(
                responsiveWidth(20),
                responsiveHeight(6),
                responsiveWidth(20),
                responsiveHeight(18),
              ),
              child: Column(
                children: [
                  Container(
                    width: responsiveWidth(80),
                    height: responsiveHeight(80),
                    decoration: const BoxDecoration(
                      color: ThemeManager.errorSoft,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: SvgAssetImage(
                        imagePath: Assets.images.svgIcons.binIcon,
                        size: responsiveWidth(40),
                        color: ThemeManager.errorColor,
                      ),
                    ),
                  ),
                  24.ph,
                  AppText(
                    text: title,
                    fontSize: responsiveFontSize(24),
                    fontWeight: FontWeight.w600,
                    color: ThemeManager.blackColor,
                    textAlign: TextAlign.center,
                  ),
                  12.ph,
                  _buildMessage(context),
                  32.ph,
                  Padding(
                    padding: isTablet() ? EdgeInsets.symmetric(horizontal: responsiveWidth(100)) : EdgeInsets.zero,
                    child: Row(
                      children: [
                        Expanded(
                          child: CustomTextButton(
                            btnText: cancelLabel,
                            btnOnTap: onCancel,
                            buttonStyleType: ButtonStyleType.outlined,
                            fontSize: responsiveFontSize(16),
                          ),
                        ),
                        10.pw,
                        Expanded(
                          child: CustomTextButton(
                            btnText: confirmLabel,
                            btnOnTap: onConfirm,
                            buttonStyleType: ButtonStyleType.logout,
                            fontSize: responsiveFontSize(16),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
