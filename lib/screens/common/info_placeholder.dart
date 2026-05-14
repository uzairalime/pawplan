import 'package:pawplan/core/theme/theme_manager.dart';
import 'package:pawplan/screens/common/app_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class InfoPlaceholder extends StatelessWidget {
  final String message;

  const InfoPlaceholder({super.key, required this.message});

  @override
  /// Renders a centered informational placeholder message.
  Widget build(BuildContext context) {
    return Center(
      child: AppText(
        text: message,
        fontSize: 14.sp,
        color: ThemeManager.grey600,
        textAlign: TextAlign.center,
      ),
    );
  }
}
