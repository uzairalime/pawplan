import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ThemeManager {
  static const String fontFamily = 'PlusJakartaSans';

  static const Color primaryColor = Color(0xFFFFB300);
  static const Color secondaryColor = Color(0xFFE67E22);
  static const Color tertiaryColor = Color(0xFF4CAF50);
  static const Color neutralColor = Color(0xFF5D4037);
  static const Color backgroundColor = Color(0xFFFFD6CC);
  static const Color surfaceColor = Color(0xFFFCE7E2);
  static const Color whiteColor = Color(0xFFFFFFFF);
  static const Color blackColor = Color(0xFF000000);
  static const Color green50 = Color(0xFFBFFFEE);
  static const Color royalPurple = Color(0xFF642CA9);
  static const Color errorColor = Color(0xFFE85F5C);
  static const Color successColor = Color(0xFF4CAF50);
  static const Color infoColor = Color(0xFF2196F3);
  static const Color disabledButtonColor = Color(0xFF8C8C8D);
  static const Color black50 = Color(0xFF170041);

  // text colors
  static const Color textPrimaryColor = Color(0xFF7E5700);
  static const Color textSecondaryColor = Color(0xFF5B4033);
  static const Color textDisabledColor = Color(0xFF9B8174);

  static const Color blackShade1 = Color(0xFF101828);

  // button colors
  static const Color buttonPrimaryColor = Color(0xFF966700);
  static const Color buttonSecondaryColor = Color(0xFFFFE7DE);
  static const Color buttonInvertedColor = Color(0xFF4A2A21);
  static const Color buttonOutlinedBorderColor = Color(0xFF8E7D68);
  static const Color buttonDarkTextColor = Color(0xFF5B4033);

  // auth colors
  static const Color authBackgroundTop = Color(0xFFFFF2DD);
  static const Color authBackgroundMiddle = Color(0xFFFFF8F5);
  static const Color authBackgroundBottom = Color(0xFFFFF1E8);
  static const Color authScaffoldBackground = Color(0xFFFFF8F1);
  static const Color authTitleColor = Color(0xFF2C160F);
  static const Color authBodyColor = Color(0xFF5B4033);
  static const Color authMutedTextColor = Color(0xFF9B8174);
  static const Color authLabelColor = Color(0xFF4C3931);
  static const Color authCaptionColor = Color(0xFF5D4D45);
  static const Color authAccentTextColor = Color(0xFF9A6A00);
  static const Color authInputFillColor = Color(0xFFFFF0EC);
  static const Color authDividerColor = Color(0xFFFFE6DE);
  static const Color authTrustedBackground = Color(0xFFFFFCF8);
  static const Color authTrustedBorderColor = Color(0xFFFFE8DD);
  static const Color authSuccessColor = Color(0xFF61D66E);
  static const Color authSuccessTextColor = Color(0xFF0B5B24);
  static const Color authProgressMutedColor = Color(0xFFFFDDD5);
  static const Color authLogoIconColor = Color(0xFF57320C);
  static const Color authDecorationColor = Color(0xFFD7B88B);

  // Status colors
  static const Color warningStrong = Color(0xFF7F6711);
  static const Color warningSoft = Color(0xFFFFF9E5);
  static const Color successStrongGreen = Color(0xFF1C8056);

  // red shades
  static const Color redShade1 = Color(0xFFFF383C);

  // green
  static const Color lightGreen = Color(0xFFBDFFEE);
  static const Color greenIconColor = Color(0xFF00A63E);
  static const Color mintGreen50 = Color(0xFFC5FFCD);
  static const Color green300 = Color(0xFF45FFCF);
  static const Color green400 = Color(0xFF1DFFC4);
  static const Color green600 = Color(0xFF00AD80);
  static const Color green950 = Color(0xFF000A08);
  static const Color darkGreen950 = Color(0xFF00150A);
  static const Color greenBase = Color(0xFF36B37E);
  static const Color aquamarineGreen = Color(0xFFE6FFF8);
  static const Color successSoftGreen = Color(0xFFE3FCEF);
  static const Color hopeGreen = Color(0xFF02B35A);

  static const Color greenShade1 = Color(0xFF008810);
  static const Color greenShade2 = Color(0xFF005B3D);

  // Caribbean Green
  static const Color caribbeanGreen500 = Color(0xFF06D6A0);
  static const Color caribbeanGreen600 = Color(0xFF00AD80);
  static const Color caribbeanGreen700 = Color(0xFF008462);
  static const Color caribbeanGreen800 = Color(0xFF005C44);
  static const Color caribbeanGreen900 = Color(0xFF003326);

  // grey
  static const Color grey50 = Color(0xFFF5F5F5);
  static const Color gray100 = Color(0xFFDDDEDF);
  static const Color gray200 = Color(0xFFC3C5C8);
  static const Color gray100shade2 = Color(0xFFDDDEDF);
  static const Color gray400 = Color(0xFF91959B);
  static const Color grayScale400 = Color(0xFF818898);
  static const Color gray500 = Color(0xFF7A7E84);
  static const Color gray600 = Color(0xFF63676D);
  static const Color gray700 = Color(0xFF4D5157);
  static const Color gray800 = Color(0xFF383B40);
  static const Color gray900 = Color(0xFF212326);
  static const Color gray950 = Color(0xFF191A1B);
  static const Color grayShade1 = Color(0xFFEDEDED);
  static const Color grayShade2 = Color(0xFFEEEEEE);

  static const Color gray50 = Color(0xFFFAFAFA);
  static const Color grey100 = Color(0xFFF4F5F5);
  static const Color grey200 = Color(0xFFCACCCE);
  static const Color grey300 = Color(0xFFAAADB1);
  static const Color grey500 = Color(0xFF7A7E84);
  static const Color grey600 = Color(0xFF63676D);
  static const Color grey900 = Color(0xFF212326);

  // purple
  static const Color lightPurple = Color(0xFFE7DBF6);
  static const Color purpleTextColor = Color(0xFFA982D9);
  static const Color purpleBorder = Color(0xFFE1D7FD);
  static const Color purpleShade1 = Color(0xFFEAE6FF);
  static const Color purpleShade2 = Color(0xFF3E2E61);
  static const Color purpleShade3 = Color(0xFFF4EDFF);
  static const Color purpleShade4 = Color(0xFFF7F3FC);
  static const List<Color> purpleGradient = [
    Color(0xFFF0E8FC),
    Color(0xFFE4D3FF),
    Color(0xFFF4EDFF),
  ];
  static const List<Color> lightPurpleGradient = [
    Color(0xFFDABDFF),
    Color(0xFFFFFFFF),
  ];

  // orange
  static const Color lightOrange = Color(0xFFFEF2BE);
  static const Color orange = Color(0xFFFF9B05);
  static const Color orangeFlash = Color(0xFFFF8700);
  static const List<Color> lightOrangeGradient = [
    Color(0xFFFFE7BD),
    whiteColor,
  ];

  // yellow
  static const Color yellowBase = Color(0xFFEFBF14);
  static const Color yellow50 = Color(0xFFFFFDF4);
  static const Color yellow200 = Color(0xFFFFEEA4);
  static const Color yellow400 = Color(0xFFFFD308);
  static const Color yellow700 = Color(0xFFB59D33);
  static const Color yellow950 = Color(0xFF4F430C);
  static const List<Color> yellowGradient = [
    Color(0xFFFCFBE8),
    Color(0xFFFFFBD5),
    Color(0xFFFFF9E7),
  ];
  static const List<Color> backgroundYellowGradient = [
    Color(0xFFFFEBBD),
    whiteColor,
  ];

  static const List<Color> dialogYellowGradient = [
    Color(0xFFFFE676),
    whiteColor,
  ];

  static const List<Color> backgroundOrangeGradient = [
    Color(0xFFFCF2E8),
    Color(0xFFFEF0D3),
    Color(0xFFFFF9ED),
  ];

  static const List<Color> aiInsightsCardGradient = [
    Color(0xFFe0fff5),
    Color(0xFFfcfae5),
  ];

  // Gold
  static const Color goldBase = Color(0xFFF6B82A);
  static const Color goldTertiary = Color(0xFFFEF7E9);

  // blue
  static const Color lightBlue = Color(0xFFD1E5FF);
  static const Color cyan50 = Color(0xFFD6F5FF);
  static const Color blueInfoBase = Color(0xFF0057FF);
  static const Color blueInfoSoft = Color(0xFFF2F7FF);
  static const Color lightBlueShade1 = Color(0xFFEFF6FF);
  static const Color lightBlueShade2 = Color(0xFFE5EFFF);
  static const Color lightBlueShade3 = Color(0xFF60E4FF);
  static const Color lightBlueShade4 = Color(0xFF00A4D6);
  static const Color blueShade1 = Color(0xFF3248C0);
  static const Color blueShade2 = Color(0xFF001587);
  static const Color blueShade3 = Color(0xFF4177DF);

  static const List<Color> blueGradient = [
    Color(0xFFE8F0FC),
    Color(0xFFE2EDFF),
    Color(0xFFE7F4FF),
  ];
  static const List<Color> lightBlueGradient = [
    Color(0xFFDAF8FE),
    Color(0xFFBFEEFE),
    Color(0xFFEAF6FD),
  ];
  static const List<Color> backgroundBlueGradient = [
    Color(0xFFBDF3FF),
    whiteColor,
  ];
  static const List<Color> topicSheetBlueGradient = [
    Color(0xFFC5ECFF),
    whiteColor,
  ];
  static const List<Color> backgroundGreenGradient = [mintGreen50, whiteColor];
  static const List<Color> lightGreenGradient = [
    Color(0xFFE8FCE9),
    Color(0xFFD5FFDB),
    Color(0xFFE7FFE7),
  ];
  static const List<Color> mintGreenGradient = [mintGreen50, whiteColor];

  // red
  static const Color errorStrong = Color(0xFF9A1F00);
  static const Color errorSoft = Color(0xFFFCEFEE);
  static const Color errorBase = Color(0xFFDE0B0B);
  static const List<Color> lightRedGradient = [
    Color(0xFFFDE2ED),
    Color(0xFFFFC3DF),
    Color(0xFFFDEDFF),
  ];

  // card colors
  static const Color cardColor1 = Color(0xFF642CA9);
  static const Color cardColor2 = Color(0xFF60E4FF);
  static const Color cardColor3 = Color(0xFFFFE1BA);
  static const Color cardColor4 = Color(0xFFAFFBF4);
  static const Color cardColor5 = Color(0xFFFCEFEE);
  static const Color cardColor6 = Color(0xFFB3FFC0);
  static const Color cardColor7 = Color(0xFFFEF2C5);
  static const Color cardColor8 = Color(0xFFC1D4FF);
  static const Color cardColor9 = Color(0xFFE7F7D4);
  static const Color cardColor10 = Color(0xFF1FFFDD);
  static const Color cardColor11 = Color(0xFFFFF9C4);
  static const Color cardColor12 = Color(0xFF1DEEB7);
  static const Color cardColor13 = Color(0xFFBBFBF5);
  static const Color cardColor14 = Color(0xFFFFE1B4);
  static const Color inchargeTagColor1 = Color(0xFF3E2E61);
  static const Color inchargeTagColor2 = Color(0xFF007398);
  static const Color inchargeTagColor3 = Color(0xFF92054B);

  static const List<Color> cardColors = [
    cardColor1,
    cardColor2,
    cardColor3,
    cardColor4,
    cardColor5,
    cardColor6,
    cardColor7,
    cardColor8,
    cardColor9,
    cardColor10,
    cardColor11,
    cardColor12,
    cardColor13,
    cardColor14,
  ];

  static const List<Color> inchargeTagColors = [
    inchargeTagColor1,
    inchargeTagColor2,
    inchargeTagColor3,
  ];

  // sheet
  static const List<Color> deleteSheetGradient = [
    Color(0xFFFFE7E1),
    whiteColor,
  ];
  // teacher profile sheet
  static const List<Color> teacherProfileSheetGradient = [
    Color(0xFFE4D0FF),
    whiteColor,
  ];
  static const List<Color> studentProfileSheetGradient = [
    Color(0xFFFFFBD0),
    whiteColor,
  ];

  // padding sizes
  // static double padding4 = isTablet() ? 4.0 : 4.w;
  // static double padding6 = isTablet() ? 6.0 : 6.w;
  // static double padding8 = isTablet() ? 8.0 : 8.w;
  // static double padding9 = isTablet() ? 9.0 : 9.w;
  // static double padding10 = isTablet() ? 10.0 : 10.w;
  // static double padding12 = isTablet() ? 12.0 : 12.w;
  // static double padding14 = isTablet() ? 14.0 : 14.w;
  // static double padding16 = isTablet() ? 16.0 : 16.w;
  // static double padding17 = isTablet() ? 17.0 : 17.w;
  // static double padding18 = isTablet() ? 18.0 : 18.w;
  // static double padding20 = isTablet() ? 20.0 : 20.w;
  // static double padding22 = isTablet() ? 22.0 : 22.w;
  // static double padding24 = isTablet() ? 24.0 : 24.w;
  // static double padding26 = isTablet() ? 26.0 : 26.w;
  // static double padding28 = isTablet() ? 28.0 : 28.w;
  // static double padding30 = isTablet() ? 30.0 : 30.w;
  // static double padding32 = isTablet() ? 32.0 : 32.w;
  // static double padding40 = isTablet() ? 40.0 : 40.w;

  // box Sizes in need box differnce of 2 like 2, 4, 6, 8, 10, 12, 14, 16, 18, 20, 22, 24, 26, 28, 30, 32
  // static double boxSize2 = isTablet() ? 2.0 : 2.w;
  // static double boxSize4 = isTablet() ? 4.0 : 4.w;
  // static double boxSize6 = isTablet() ? 6.0 : 6.w;
  // static double boxSize8 = isTablet() ? 8.0 : 8.w;
  // static double boxSize10 = isTablet() ? 10.0 : 10.w ;
  // static double boxSize12 = isTablet() ? 12.0 : 12.w;
  // static double boxSize14 = isTablet() ? 14.0 : 14.w;
  // static double boxSize16 = isTablet() ? 16.0 : 16.w;
  // static double boxSize17 = isTablet() ? 17.0 : 17.w;
  // static double boxSize18 = isTablet() ? 18.0 : 18.w;
  // static double boxSize20 = isTablet() ? 20.0 : 20.w;
  // static double boxSize22 = isTablet() ? 22.0 : 22.w;
  // static double boxSize24 = isTablet() ? 24.0 : 24.w;
  // static double boxSize26 = isTablet() ? 26.0 : 26.w;
  // static double boxSize28 = isTablet() ? 28.0 : 28.w;
  // static double boxSize30 = isTablet() ? 30.0 : 30.w;
  // static double boxSize32 = isTablet() ? 32.0 : 32.w;

  // font sizes
  // static double fontSize10 = isTablet() ? 10.0 : 10.sp;
  // static double fontSize11 = isTablet() ? 11.0 : 11.sp;
  // static double fontSize12 = isTablet() ? 12.0 : 12.sp;
  // static double fontSize13 = isTablet() ? 13.0 : 13.sp;
  // static double fontSize14 = isTablet() ? 14.0 : 14.sp;
  // static double fontSize15 = isTablet() ? 15.0 : 15.sp;
  // static double fontSize16 = isTablet() ? 16.0 : 16.sp;
  // static double fontSize18 = isTablet() ? 18.0 : 18.sp;
  // static double fontSize20 = isTablet() ? 20.0 : 20.sp;
  // static double fontSize22 = isTablet() ? 22.0 : 22.sp;
  // static double fontSize24 = isTablet() ? 24.0 : 24.sp;
  // static double fontSize26 = isTablet() ? 26.0 : 26.sp;
  // static double fontSize28 = isTablet() ? 28.0 : 28.sp;
  // static double fontSize30 = isTablet() ? 30.0 : 30.sp;
  // static double fontSize32 = isTablet() ? 32.0 : 32.sp;

  // radius
  // static double radius2 = isTablet() ? 2.0 : 2.r;
  // static double radius4 = isTablet() ? 4.0 : 4.r;
  // static double radius6 = isTablet() ? 6.0 : 6.r;
  // static double radius8 = isTablet() ? 8.0 : 8.r;
  // static double radius10 = isTablet() ? 10.0 : 10.r;
  // static double radius12 = isTablet() ? 12.0 : 12.r;
  // static double radius14 = isTablet() ? 14.0 : 14.r;
  // static double radius16 = isTablet() ? 16.0 : 16.r;
  // static double radius18 = isTablet() ? 18.0 : 18.r;
  // static double radius20 = isTablet() ? 20.0 : 20.r;
  // static double radius22 = isTablet() ? 22.0 : 22.r;
  // static double radius24 = isTablet() ? 24.0 : 24.r;
  // static double radius26 = isTablet() ? 26.0 : 26.r;
  // static double radius28 = isTablet() ? 28.0 : 28.r;
  // static double radius30 = isTablet() ? 30.0 : 30.r;
  // static double radius32 = isTablet() ? 32.0 : 32.r;
  static double circularRadius = isTablet() ? 999.0 : 999.r;

  // default paddings
  // static double defaultPadding = isTablet() ? 16.0 : 16.w;
  // static double defaultHorizontalPadding = isTablet() ? 40.0 : 20.w;
  // static double defaultVerticalPadding = isTablet() ? 16.0 : 16.h;

  // widths
  // static double width2 = isTablet() ? 2.0 : 2.w;
  // static double width3 = isTablet() ? 3.0 : 3.w;
  // static double width4 = isTablet() ? 4.0 : 4.w;
  // static double width5 = isTablet() ? 5.0 : 5.w;
  // static double width6 = isTablet() ? 6.0 : 6.w;
  // static double width8 = isTablet() ? 8.0 : 8.w;
  // static double width10 = isTablet() ? 10.0 : 10.w;
  // static double width12 = isTablet() ? 12.0 : 12.w;
  // static double width13 = isTablet() ? 13.0 : 13.w;
  // static double width14 = isTablet() ? 14.0 : 14.w;
  // static double width15 = isTablet() ? 15.0 : 15.w;
  // static double width16 = isTablet() ? 16.0 : 16.w;
  // static double width17 = isTablet() ? 17.0 : 17.w;
  // static double width18 = isTablet() ? 18.0 : 18.w;
  // static double width20 = isTablet() ? 20.0 : 20.w;
  // static double width22 = isTablet() ? 22.0 : 22.w;
  // static double width24 = isTablet() ? 24.0 : 24.w;
  // static double width26 = isTablet() ? 26.0 : 26.w;
  // static double width28 = isTablet() ? 28.0 : 28.w;
  // static double width30 = isTablet() ? 30.0 : 30.w;
  // static double width32 = isTablet() ? 32.0 : 32.w;
  // static double width36 = isTablet() ? 36.0 : 36.w;
  // static double width40 = isTablet() ? 40.0 : 40.w;
  // static double width44 = isTablet() ? 44.0 : 44.w;
  // static double width48 = isTablet() ? 48.0 : 48.w;
  // static double width52 = isTablet() ? 52.0 : 52.w;
  // static double width56 = isTablet() ? 56.0 : 56.w;
  // static double width58 = isTablet() ? 58.0 : 58.w;
  // static double width60 = isTablet() ? 60.0 : 60.w;
  // static double width64 = isTablet() ? 64.0 : 64.w;
  // static double width80 = isTablet() ? 80.0 : 80.w;
  // static double width90 = isTablet() ? 90.0 : 90.w;
  // static double width100 = isTablet() ? 100.0 : 100.w;
  // static double width130 = isTablet() ? 130.0 : 130.w;
  // static double width120 = isTablet() ? 120.0 : 120.w;
  // static double width200 = isTablet() ? 200.0 : 200.w;
  // static double width400 = isTablet() ? 400.0 : 400.w;

  // // heights
  // static double height3 = isTablet() ? 3.0 : 3.h;
  // static double height4 = isTablet() ? 4.0 : 4.h;
  // static double height5 = isTablet() ? 5.0 : 5.h;
  // static double height6 = isTablet() ? 6.0 : 6.h;
  // static double height7 = isTablet() ? 7.0 : 7.h;
  // static double height8 = isTablet() ? 8.0 : 8.h;
  // static double height9Point5 = isTablet() ? 9.5 : 9.5.h;
  // static double height10 = isTablet() ? 10.0 : 10.h;
  // static double height12 = isTablet() ? 12.0 : 12.h;
  // static double height14 = isTablet() ? 14.0 : 14.h;
  // static double height15 = isTablet() ? 15.0 : 15.h;
  // static double height16 = isTablet() ? 16.0 : 16.h;
  // static double height17 = isTablet() ? 17.0 : 17.h;
  // static double height18 = isTablet() ? 18.0 : 18.h;
  // static double height20 = isTablet() ? 20.0 : 20.h;
  // static double height22 = isTablet() ? 22.0 : 22.h;
  // static double height24 = isTablet() ? 24.0 : 24.h;
  // static double height25 = isTablet() ? 25.0 : 25.h;
  // static double height26 = isTablet() ? 26.0 : 26.h;
  // static double height28 = isTablet() ? 28.0 : 28.h;
  // static double height30 = isTablet() ? 30.0 : 30.h;
  // static double height32 = isTablet() ? 32.0 : 32.h;
  // static double height34 = isTablet() ? 34.0 : 34.h;
  // static double height35 = isTablet() ? 35.0 : 35.h;
  // static double height40 = isTablet() ? 40.0 : 40.h;
  // static double height46 = isTablet() ? 46.0 : 46.h;
  // static double height48 = isTablet() ? 48.0 : 48.h;
  // static double height50 = isTablet() ? 50.0 : 50.h;
  // static double height52 = isTablet() ? 52.0 : 52.h;
  // static double height55 = isTablet() ? 55.0 : 55.h;
  // static double height56 = isTablet() ? 56.0 : 56.h;
  // static double height58 = isTablet() ? 58.0 : 58.h;
  // static double height60 = isTablet() ? 60.0 : 60.h;
  // static double height64 = isTablet() ? 64.0 : 64.h;
  // static double height65 = isTablet() ? 65.0 : 65.h;
  // static double height70 = isTablet() ? 70.0 : 70.h;
  // static double height73 = isTablet() ? 73.0 : 73.h;
  // static double height75 = isTablet() ? 75.0 : 75.h;
  // static double height80 = isTablet() ? 80.0 : 80.h;
  // static double height85 = isTablet() ? 85.0 : 85.h;
  // static double height90 = isTablet() ? 90.0 : 90.h;
  // static double height95 = isTablet() ? 95.0 : 95.h;
  // static double height100 = isTablet() ? 100.0 : 100.h;
  // static double height110 = isTablet() ? 110.0 : 110.h;
  // static double height120 = isTablet() ? 120.0 : 120.h;
  // static double height182 = isTablet() ? 182.0 : 182.h;
  // static double height330 = isTablet() ? 330.0 : 330.h;

  // cards
  static double toDoCardheight = isTablet() ? 348.0 : 357.w;
  //

  //

  static final lightTheme = ThemeData(
    useMaterial3: false,
    fontFamily: ThemeManager.fontFamily,
    splashColor: Colors.transparent,
    hoverColor: Colors.transparent,
    brightness: Brightness.light,
    highlightColor: Colors.transparent,
    textSelectionTheme: TextSelectionThemeData(
      cursorColor: ThemeManager.primaryColor,
      selectionColor: ThemeManager.primaryColor.withValues(alpha: 0.2),
      selectionHandleColor: ThemeManager.primaryColor,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: ThemeManager.surfaceColor,
      elevation: 0,
      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarColor: ThemeManager.surfaceColor,
        systemNavigationBarColor: ThemeManager.backgroundColor,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
    ),
    scaffoldBackgroundColor: ThemeManager.backgroundColor,
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: ThemeManager.surfaceColor,
    ),
    dialogTheme: DialogThemeData(backgroundColor: ThemeManager.surfaceColor),
    colorScheme: ColorScheme(
      brightness: Brightness.light,
      primary: ThemeManager.primaryColor,
      onPrimary: ThemeManager.neutralColor,
      secondary: ThemeManager.secondaryColor,
      onSecondary: ThemeManager.whiteColor,
      error: ThemeManager.errorBase,
      onError: ThemeManager.whiteColor,
      surface: ThemeManager.surfaceColor,
      onSurface: ThemeManager.neutralColor,
    ),
    textTheme: TextTheme(
      titleSmall: TextStyle(
        fontSize: 16.sp,
        fontWeight: FontWeight.w400,
        color: ThemeManager.neutralColor,
        height: 1.2,
      ),
      titleMedium: TextStyle(
        fontSize: 18.sp,
        fontWeight: FontWeight.w500,
        color: ThemeManager.neutralColor,
        height: 1.2,
      ),
      titleLarge: TextStyle(
        fontSize: 24.sp,
        fontWeight: FontWeight.w600,
        color: ThemeManager.neutralColor,
        height: 1.2,
      ),
      displaySmall: TextStyle(
        fontSize: 14.sp,
        fontWeight: FontWeight.w500,
        color: ThemeManager.neutralColor.withValues(alpha: 0.65),
        height: 1.2,
      ),
      displayMedium: TextStyle(
        fontSize: 18.sp,
        fontWeight: FontWeight.w600,
        color: ThemeManager.neutralColor,
        height: 1.2,
      ),
      bodySmall: TextStyle(
        fontSize: 14.sp,
        fontWeight: FontWeight.w400,
        color: ThemeManager.neutralColor,
        height: 1.2,
      ),
      bodyMedium: TextStyle(
        fontSize: 16.sp,
        fontWeight: FontWeight.w400,
        color: ThemeManager.neutralColor.withValues(alpha: 0.78),
        height: 1.2,
      ),
    ),
  );

  static final darkTheme = ThemeData(
    useMaterial3: false,
    fontFamily: ThemeManager.fontFamily,
    splashColor: Colors.transparent,
    hoverColor: Colors.transparent,
    brightness: Brightness.dark,
    highlightColor: Colors.transparent,
    textSelectionTheme: TextSelectionThemeData(
      cursorColor: ThemeManager.primaryColor,
      selectionColor: ThemeManager.primaryColor.withValues(alpha: 0.3),
      selectionHandleColor: ThemeManager.primaryColor,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: ThemeManager.neutralColor,
      elevation: 0,
      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarColor: ThemeManager.neutralColor,
        systemNavigationBarColor: ThemeManager.neutralColor,
        statusBarIconBrightness: Brightness.light,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
    ),
    scaffoldBackgroundColor: ThemeManager.neutralColor,
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: ThemeManager.neutralColor,
    ),
    dialogTheme: DialogThemeData(backgroundColor: ThemeManager.neutralColor),
    colorScheme: ColorScheme(
      brightness: Brightness.dark,
      primary: ThemeManager.primaryColor,
      onPrimary: ThemeManager.neutralColor,
      secondary: ThemeManager.secondaryColor,
      onSecondary: ThemeManager.whiteColor,
      error: ThemeManager.errorBase,
      onError: ThemeManager.whiteColor,
      surface: ThemeManager.surfaceColor,
      onSurface: ThemeManager.whiteColor,
    ),
    textTheme: TextTheme(
      titleSmall: TextStyle(
        fontSize: 18.sp,
        fontWeight: FontWeight.w700,
        color: ThemeManager.whiteColor,
        height: 1.2,
      ),
      bodyMedium: TextStyle(
        fontSize: 16.sp,
        fontWeight: FontWeight.w400,
        color: ThemeManager.whiteColor.withValues(alpha: 0.78),
        height: 1.2,
      ),
    ),
  );
}

/// Device type checkers
bool isMobile() {
  final double screenWidth = ScreenUtil().screenWidth;
  return screenWidth < 600;
}

bool isTablet() {
  final double screenWidth = ScreenUtil().screenWidth;
  return screenWidth >= 600 && screenWidth < 1200;
}

bool isDesktop() {
  final double screenWidth = ScreenUtil().screenWidth;
  return screenWidth >= 1200;
}

double responsiveFontSize(double size) {
  return size.sp;
}

double responsiveWidth(double width) {
  return width.w;
}

double responsiveHeight(double height) {
  return height.h;
}

double responsiveRadius(double radius) {
  return radius.r;
}
