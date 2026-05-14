import 'package:pawplan/core/theme/theme_manager.dart';
import 'package:flutter/material.dart';

class CustomLoader extends StatelessWidget {
  final Color? color;
  final double width;
  final double height;
  final double strokeWidth;

  const CustomLoader({
    super.key,
    this.color,
    this.width = 24,
    this.height = 24,
    this.strokeWidth = 4,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: width,
        height: height,
        child: CircularProgressIndicator(
          color: color ?? ThemeManager.royalPurple,
          strokeCap: StrokeCap.round,
          strokeWidth: strokeWidth,
        ),
      ),
    );
  }
}
