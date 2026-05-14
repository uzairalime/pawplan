import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:pawplan/core/app_assets/assets.gen.dart';
import 'package:pawplan/screens/common/cache_image/manager/image_cache_manager.dart';

class CachedImage extends StatelessWidget {
  final String imageUrl;
  final String? cacheKey;
  final String? placeholderPath;
  final BoxFit fit;
  final double? width;
  final double? height;
  final Alignment alignment;
  final Widget? errorWidget;
  final Widget? loadingWidget;
  final ImagePriority priority;

  const CachedImage({
    super.key,
    required this.imageUrl,
    this.placeholderPath,
    this.cacheKey,
    this.fit = BoxFit.cover,
    this.width,
    this.height,
    this.alignment = Alignment.center,
    this.errorWidget,
    this.loadingWidget,
    this.priority = ImagePriority.normal,
  });

  @override
  Widget build(BuildContext context) {
    // If imageUrl is empty and we have a placeholder, show placeholder
    if (imageUrl.isEmpty && placeholderPath != null) {
      return Image.asset(
        placeholderPath!,
        fit: fit,
        width: width,
        height: height,
        alignment: alignment,
      );
    }

    return CachedNetworkImage(
      imageUrl: imageUrl,
      cacheManager: ImageCacheManager(), // Use custom cache manager
      httpHeaders: {
        'X-Image-Priority': priority.name, // Set priority for request
      },
      placeholder: (context, url) =>
          loadingWidget ??
          Image.asset(
            placeholderPath ?? Assets.images.pngIcons.backgroudTabletImg.path,
            fit: fit,
            width: width,
            height: height,
            alignment: alignment,
          ),
      errorWidget: (context, url, error) =>
          errorWidget ??
          Image.asset(
            placeholderPath ?? Assets.images.pngIcons.backgroudTabletImg.path,
            fit: fit,
            width: width,
            height: height,
            alignment: alignment,
          ),
      fit: fit,
      width: width,
      height: height,
      alignment: alignment,
      cacheKey: cacheKey ?? imageUrl,
      fadeOutCurve: Curves.easeOut,
      fadeInCurve: Curves.easeIn,
      // Memory cache optimization - keeps decoded images in memory
      memCacheWidth: (width != null && width!.isFinite && width! > 0)
          ? width!.toInt()
          : null,
      memCacheHeight: (height != null && height!.isFinite && height! > 0)
          ? height!.toInt()
          : null,
      maxWidthDiskCache: null, // Don't resize on disk to avoid distortion
      maxHeightDiskCache: null, // Don't resize on disk to avoid distortion
    );
  }
}

/// Image loading priority levels
enum ImagePriority {
  high, // Visible images, hero images
  normal, // Standard product images
  low, // Off-screen images, prefetch
}
