import 'package:pawplan/core/theme/theme_manager.dart';
import 'package:pawplan/utils/extensions.dart';
import 'package:flutter/material.dart';

class BaseScaffold extends StatelessWidget {
  final PreferredSizeWidget? appBar;
  final Widget body;
  final Widget? floatingActionButton;
  final Widget? bottomNavigationBar;
  final bool extendBodyBehindAppBar;
  final bool? resizeToAvoidBottomInset;
  final Widget? bottomSheet;
  final List<Widget>? persistentFooterButtons;
  final bool isTeacher;
  final bool isYellowBackground;
  final bool isBlueBackground;
  final bool isWhiteBackground;
  final Color? backgroundColor;

  const BaseScaffold({
    super.key,
    this.appBar,
    required this.body,
    this.floatingActionButton,
    this.bottomNavigationBar,
    this.extendBodyBehindAppBar = false,
    this.resizeToAvoidBottomInset,
    this.bottomSheet,
    this.persistentFooterButtons,
    this.isTeacher = false,
    this.isYellowBackground = false,
    this.isBlueBackground = false,
    this.isWhiteBackground = false,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: displayWidth(context),
      height: displayHeight(context),
      decoration: BoxDecoration(
        color: backgroundColor,
        // image: !isTeacher && !isWhiteBackground && !isBlueBackground
        //     ? DecorationImage(
        //         image: AssetImage(
        //           isTablet()
        //               ? "assets/images/pngIcons/backgroud_tablet_img.png"
        //               : isTeacher
        //               ? Assets.images.pngIcons.background.path
        //               : Assets.images.pngIcons.background.path,
        //         ),
        //         fit: BoxFit.cover,
        //       )
        //     : null,
        // color: !isTeacher && !isBlueBackground ? ThemeManager.whiteColor : null,
        gradient: isTeacher
            ? LinearGradient(
                colors: ThemeManager.lightPurpleGradient,
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: const [0.0, 0.16],
              )
            : isYellowBackground
            ? LinearGradient(
                colors: ThemeManager.backgroundYellowGradient,
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: const [0.0, 1.0],
              )
            : isBlueBackground
            ? LinearGradient(
                colors: ThemeManager.backgroundBlueGradient,
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: const [0.0, 0.3],
              )
            : null,
      ),
      child: SafeArea(
        bottom: true,
        child: Scaffold(
          backgroundColor: Colors.transparent,
          resizeToAvoidBottomInset: resizeToAvoidBottomInset,
          appBar: appBar,
          body: body,
          floatingActionButton: floatingActionButton,
          bottomNavigationBar: bottomNavigationBar,
          extendBodyBehindAppBar: extendBodyBehindAppBar,
          bottomSheet: bottomSheet,
          persistentFooterDecoration: BoxDecoration(),
          persistentFooterButtons: persistentFooterButtons,
        ),
      ),
    );
  }
}
