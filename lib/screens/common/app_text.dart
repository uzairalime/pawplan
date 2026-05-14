import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

enum TextStyleType {
  ///FontSize: 16
  ///Color: White
  titleSmall,

  ///FontSize: 18
  ///Color: Black
  titleMedium,

  ///FontSize: 24
  ///Color: Black
  titleLarge,

  ///FontSize: 14
  ///Color: Black
  bodySmall,

  ///FontSize: 18
  ///Color: Grey
  bodyMedium,

  ///FontSize: 10
  ///Color: Black
  displaySmall,

  ///FontSize: 18
  displayMedium,
}

class AppText extends StatelessWidget {
  final String text;
  final TextStyleType styleType;
  final Color? color;
  final double? fontSize;
  final FontWeight? fontWeight;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;
  final TextDecoration? decoration;
  final double? height;
  final double? letterSpacing;
  final String fontFamily;

  const AppText({
    super.key,
    required this.text,
    this.styleType = TextStyleType.bodySmall,
    this.color,
    this.fontSize,
    this.fontWeight,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.decoration,
    this.height,
    this.letterSpacing,
    this.fontFamily = 'lato',
  });

  @override
  Widget build(BuildContext context) {
    final baseStyle = styleType.resolve(Theme.of(context).textTheme);
    final style = baseStyle.copyWith(
      fontSize: fontSize ?? baseStyle.fontSize,
      fontWeight: fontWeight ?? baseStyle.fontWeight,
      color: color ?? baseStyle.color,
      decoration: decoration,
      height: height,
      letterSpacing: letterSpacing,
      fontFamily: fontFamily,
    );

    return Text(
      text.tr(),
      style: style,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }
}

extension AppTextStyleExtension on TextStyleType {
  TextStyle resolve(TextTheme theme) {
    switch (this) {
      case TextStyleType.titleSmall:
        return theme.titleSmall!;
      case TextStyleType.titleMedium:
        return theme.titleMedium!;
      case TextStyleType.titleLarge:
        return theme.titleLarge!;
      case TextStyleType.bodyMedium:
        return theme.bodyMedium!;
      case TextStyleType.bodySmall:
        return theme.bodySmall!;
      case TextStyleType.displaySmall:
        return theme.displaySmall!;
      case TextStyleType.displayMedium:
        return theme.displayMedium!;
    }
  }
}
