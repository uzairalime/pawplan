import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AppSystemOverlay extends StatelessWidget {
  final Widget child;
  final Color statusBarColor;
  final Color navigationBarColor;
  final Brightness statusBarIconBrightness;
  final Brightness navigationBarIconBrightness;

  const AppSystemOverlay({
    super.key,
    required this.child,
    this.statusBarColor = Colors.transparent,
    this.navigationBarColor = Colors.transparent,
    this.statusBarIconBrightness = Brightness.dark,
    this.navigationBarIconBrightness = Brightness.dark,
  });

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: statusBarColor,
        systemNavigationBarColor: navigationBarColor,
        statusBarIconBrightness: statusBarIconBrightness,
        systemNavigationBarIconBrightness: navigationBarIconBrightness,
      ),
      child: child,
    );
  }
}
