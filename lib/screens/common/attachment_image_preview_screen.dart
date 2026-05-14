import 'package:pawplan/core/app_assets/assets.gen.dart';
import 'package:pawplan/core/theme/theme_manager.dart';
import 'package:pawplan/screens/common/svg_asset_image.dart';
import 'package:pawplan/services/file_download_service.dart';
import 'package:pawplan/utils/log.dart';
import 'package:pawplan/utils/toast_message.dart';
import 'package:flutter/material.dart';
import 'package:photo_view/photo_view.dart';

/// Single-image attachment viewer rendered inside a popup dialog.
class AttachmentImagePreviewScreen extends StatelessWidget {
  static const String routeName = '/attachmentImagePreviewScreen';

  final String imageUrl;
  final String title;

  const AttachmentImagePreviewScreen({
    super.key,
    required this.imageUrl,
    required this.title,
  });

  /// Downloads the currently previewed image using the shared download service.
  Future<void> _onDownloadTap() async {
    try {
      ToastMessage.show(msg: 'Downloading...');
      final FileDownloadResult result = await FileDownloadService()
          .downloadFile(
            FileDownloadRequest(
              fileUrl: imageUrl,
              fileTitle: title,
              fallbackFileName: 'image',
            ),
          );
      Log.info('Attachment downloaded to ${result.localFile.path}');
      ToastMessage.show(msg: 'Saved to: ${result.localFile.path}');
    } catch (error, stackTrace) {
      Log.error(
        'Failed to download image attachment: $title',
        error,
        stackTrace,
      );
      final String message = error is FileDownloadException
          ? error.message
          : 'Download failed. Please try again.';
      ToastMessage.show(msg: message);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      elevation: 0,
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Spacer(),
                    InkWell(
                      onTap: () {
                        Navigator.of(context).pop();
                      },
                      child: Container(
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: ThemeManager.blackColor.withValues(alpha: 0.4),
                          shape: BoxShape.circle,
                        ),
                        child: SvgImage(
                          imagePath: Assets.images.svgIcons.crossIcon,
                          color: ThemeManager.whiteColor,
                        ),
                      ),
                    ),
                  ],
                ),
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxHeight: 420),
                    child: Stack(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: ThemeManager.whiteColor,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: ThemeManager.gray100,
                              width: 2.23,
                            ),
                          ),
                          child: PhotoView(
                            imageProvider: NetworkImage(imageUrl),
                            backgroundDecoration: const BoxDecoration(
                              color: ThemeManager.whiteColor,
                            ),
                            minScale: PhotoViewComputedScale.contained,
                            maxScale: PhotoViewComputedScale.covered * 2,
                            errorBuilder: (_, _, _) => const Center(
                              child: Text(
                                'Unable to load image.',
                                style: TextStyle(
                                  color: ThemeManager.whiteColor,
                                ),
                              ),
                            ),
                          ),
                        ),
                        Align(
                          alignment: Alignment.bottomRight,
                          child: InkWell(
                            onTap: _onDownloadTap,
                            borderRadius: BorderRadius.circular(999),
                            child: Container(
                              padding: EdgeInsets.all(8),
                              margin: EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 10,
                              ),
                              decoration: BoxDecoration(
                                color: ThemeManager.blackColor.withValues(
                                  alpha: 0.4,
                                ),
                                shape: BoxShape.circle,
                              ),
                              child: SvgImage(
                                imagePath: Assets.images.svgIcons.downloadIcon,
                                color: ThemeManager.whiteColor,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: responsiveHeight(16)),
              ],
            ),
          ),
        ],
      ),
      // child: Column(
      //   crossAxisAlignment: CrossAxisAlignment.start,
      //   children: [
      //     const SizedBox(height: 25),
      //     Expanded(
      //       child: Container(
      //         // padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
      //         padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 20.h),
      //         decoration: BoxDecoration(
      //           color: ThemeManager.whiteColor,
      //           borderRadius: BorderRadius.circular(24),
      //           gradient: LinearGradient(
      //             // colors: ThemeManager.teacherProfileSheetGradient,
      //             colors: [ThemeManager.mintGreen50, ThemeManager.whiteColor],
      //             begin: Alignment.topCenter,
      //             end: Alignment.bottomCenter,
      //             stops: const [0.0, 0.05],
      //           ),
      //         ),
      //         child: Column(
      //           children: [
      //             Padding(
      //               padding: const EdgeInsets.fromLTRB(8, 6, 8, 10),
      //               child: Row(
      //                 children: [
      //                   Spacer(),
      //                   Expanded(
      //                     child: AppText(
      //                       text: title,
      //                       maxLines: 1,
      //                       overflow: TextOverflow.ellipsis,
      //                       fontSize: ThemeManager.fontSize20,
      //                       fontWeight: FontWeight.w400,
      //                     ),
      //                   ),
      //                   CloseSheetButton(
      //                     onTap: () => Navigator.of(context).pop(),
      //                   ),
      //                 ],
      //               ),
      //             ),
      //             Expanded(
      //               child: ClipRRect(
      //                 borderRadius: BorderRadius.circular(16),
      //                 child: Container(
      //                   color: ThemeManager.blackColor,
      //                   child: PhotoView(
      //                     imageProvider: NetworkImage(imageUrl),
      //                     backgroundDecoration: const BoxDecoration(
      //                       color: ThemeManager.blackColor,
      //                     ),
      //                     minScale: PhotoViewComputedScale.contained,
      //                     maxScale: PhotoViewComputedScale.covered * 2,
      //                     errorBuilder: (_, _, _) => const Center(
      //                       child: Text(
      //                         'Unable to load image.',
      //                         style: TextStyle(
      //                           color: ThemeManager.whiteColor,
      //                         ),
      //                       ),
      //                     ),
      //                   ),
      //                 ),
      //               ),
      //             ),
      //           ],
      //         ),
      //       ),
      //     ),
      //   ],
      // ),
      // ),
    );
  }
}
