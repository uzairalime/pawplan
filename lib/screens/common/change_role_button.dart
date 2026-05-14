// import 'package:easy_localization/easy_localization.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:pawplan/core/theme/theme_manager.dart';
// import 'package:pawplan/screens/common/app_text.dart';
// import 'package:pawplan/screens/common/svg_asset_image.dart';
// import 'package:pawplan/utils/extensions.dart';

// Widget buildRoleButton({
//   required String label,
//   required bool isSelected,
//   required String iconPath,
//   required VoidCallback onTap,
// }) {
//   final textColor = isSelected ? ThemeManager.blackColor : ThemeManager.grey500;
//   final iconColor = textColor;
//   return Material(
//     color: Colors.transparent,
//     child: InkWell(
//       borderRadius: BorderRadius.circular(2000.r),
//       onTap: onTap,
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 150),
//         height: 36.h,
//         padding: EdgeInsets.symmetric(horizontal: 16.w),
//         decoration: BoxDecoration(
//           color: isSelected ? ThemeManager.whiteColor : Colors.transparent,
//           borderRadius: BorderRadius.circular(2000.r),
//           boxShadow: isSelected
//               ? [
//                   BoxShadow(
//                     color: ThemeManager.blackColor.withValues(alpha: 0.08),
//                     blurRadius: 10,
//                     offset: const Offset(0, 4),
//                   ),
//                 ]
//               : null,
//         ),
//         child: Row(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             SvgAssetImage(imagePath: iconPath, size: 18, color: iconColor),
//             8.pw,
//             AppText(
//               text: label.tr(),
//               styleType: TextStyleType.bodyMedium,
//               fontWeight: FontWeight.w600,
//               color: textColor,
//             ),
//           ],
//         ),
//       ),
//     ),
//   );
// }
