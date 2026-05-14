import 'package:pawplan/core/theme/theme_manager.dart';
import 'package:pawplan/screens/common/app_text.dart';
import 'package:pawplan/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ErrorPlaceholder extends StatelessWidget {
  final String? errorMessage;
  final VoidCallback? onRetry;
  final String fallbackMessage;
  final String retryLabel;

  const ErrorPlaceholder({
    super.key,
    this.onRetry,
    this.errorMessage,
    this.fallbackMessage = 'Something went wrong',
    this.retryLabel = 'Retry',
  });

  @override
  /// Renders a centered error placeholder with a retry action.
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppText(
            text: (errorMessage?.isNotEmpty == true)
                ? errorMessage!
                : fallbackMessage,
            fontSize: 14.sp,
            color: ThemeManager.grey600,
            textAlign: TextAlign.center,
          ),
          12.ph,
          if (onRetry != null)
            InkWell(
              onTap: onRetry,
              child: AppText(
                text: retryLabel,
                fontSize: 14.sp,
                color: ThemeManager.blackColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
