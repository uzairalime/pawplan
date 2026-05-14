import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SvgAssetImage extends StatelessWidget {
  /// SVG asset path or WEBP asset/URL. File type is detected automatically.
  final String imagePath;

  /// Render size applied to width and height.
  final double size;

  /// Optional tint color applied to the SVG.
  final Color? color;

  const SvgAssetImage({
    super.key,
    required this.imagePath,
    this.size = 24,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return _buildImageWidget(
      imagePath,
      width: size.w,
      height: size.h,
      color: color,
    );
  }
}

class SvgImage extends StatelessWidget {
  /// SVG asset path or WEBP asset/URL. File type is detected automatically.
  final String imagePath;

  /// Render size applied to width and height when explicit values are omitted.
  final double? size;

  /// Explicit render width.
  final double width;

  /// Explicit render height.
  final double height;

  /// Optional tint color applied to the SVG.
  final Color? color;

  const SvgImage({
    super.key,
    required this.imagePath,
    this.size,
    this.width = 24,
    this.height = 24,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return _buildImageWidget(
      imagePath,
      width: (size ?? width).w,
      height: (size ?? height).h,
      color: color,
    );
  }
}

/// Builds an image widget from either an asset path or a WEBP network URL.
Widget _buildImageWidget(
  String imagePath, {
  double? width,
  double? height,
  Color? color,
}) {
  if (_isWebp(imagePath)) {
    if (_isNetworkPath(imagePath)) {
      return Image.network(
        imagePath,
        width: width,
        height: height,
        fit: BoxFit.contain,
        color: color,
        colorBlendMode: color != null ? BlendMode.srcIn : null,
      );
    }

    return Image.asset(
      imagePath,
      width: width,
      height: height,
      fit: BoxFit.contain,
      color: color,
      colorBlendMode: color != null ? BlendMode.srcIn : null,
    );
  }

  return SvgPicture.asset(
    imagePath,
    width: width,
    height: height,
    colorFilter: color != null
        ? ColorFilter.mode(color, BlendMode.srcIn)
        : null,
  );
}

bool _isNetworkPath(String imagePath) {
  final normalizedPath = imagePath.trim().toLowerCase();
  return normalizedPath.startsWith('http://') ||
      normalizedPath.startsWith('https://');
}

bool _isWebp(String imagePath) {
  return imagePath.trim().toLowerCase().endsWith('.webp');
}
