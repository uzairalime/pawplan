import 'package:pawplan/core/theme/theme_manager.dart';
import 'package:pawplan/screens/common/svg_asset_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomTextField extends StatelessWidget {
  final String hint;
  final int minLines;
  final int? maxLines;
  final int? maxLength;
  final dynamic suffixIcon;
  final dynamic prefixIcon;
  final String? counterText;
  final Color? prefixIconColor;
  final TextInputType textInputType;
  final bool obscureText;
  final TextInputAction? textInputAction;
  final TextEditingController? controller;
  final void Function(String?)? onChanged;
  final void Function(String)? onFieldSubmitted;
  final String? Function(String?)? validator;
  final AutovalidateMode autoValidateMode;
  final List<TextInputFormatter>? textInputFormatter;
  final VoidCallback? pressOnSuffixIcon;
  final VoidCallback? pressOnPrefixIcon;
  final FocusNode? focusNode;
  final EdgeInsetsGeometry? contentPadding;
  final bool isDense;
  final bool readOnly;
  final VoidCallback? onTapTextField;
  final TextCapitalization textCapitalization;
  final bool autofocus;
  final Color? borderColor;
  final Color? focusedBorderColor;
  final Color? fillColor;
  final Color? textColor;
  final Color? hintColor;
  final Color? cursorColor;
  final double? borderRadius;
  final double? fontSize;
  final FontWeight? fontWeight;
  final FontWeight? hintFontWeight;

  const CustomTextField({
    super.key,
    required this.hint,
    this.minLines = 1,
    this.maxLines = 1,
    this.maxLength,
    this.suffixIcon,
    this.prefixIcon,
    this.prefixIconColor,
    required this.textInputType,
    this.obscureText = false,
    this.textInputAction = TextInputAction.next,
    this.controller,
    this.validator,
    this.onChanged,
    this.onFieldSubmitted,
    this.autoValidateMode = AutovalidateMode.onUserInteraction,
    this.textInputFormatter,
    this.pressOnSuffixIcon,
    this.pressOnPrefixIcon,
    this.focusNode,
    this.contentPadding,
    this.isDense = false,
    this.readOnly = false,
    this.onTapTextField,
    this.textCapitalization = TextCapitalization.none,
    this.autofocus = false,
    this.counterText,
    this.borderColor,
    this.focusedBorderColor,
    this.fillColor,
    this.textColor,
    this.hintColor,
    this.cursorColor,
    this.borderRadius,
    this.fontSize,
    this.fontWeight,
    this.hintFontWeight,
  });

  /// Builds a reusable text field and dismisses keyboard when tapping outside.
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      autofocus: autofocus,
      onTap: onTapTextField,
      onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
      onChanged: onChanged,
      onFieldSubmitted: onFieldSubmitted,
      readOnly: readOnly,
      autovalidateMode: autoValidateMode,
      focusNode: focusNode,
      validator: validator,
      controller: controller,
      inputFormatters: textInputFormatter,
      style: Theme.of(context).textTheme.bodySmall?.copyWith(
        fontSize: fontSize ?? responsiveFontSize(14),
        color: textColor ?? const Color(0xFF5A4B45),
        fontWeight: fontWeight ?? FontWeight.w500,
      ),
      obscureText: obscureText,
      obscuringCharacter: '*',
      cursorColor: cursorColor ?? const Color(0xFFFFB000),
      cursorWidth: 1.5,
      minLines: minLines,
      maxLines: maxLines,
      maxLength: maxLength,
      keyboardType: textInputType,
      textInputAction: textInputAction,
      textCapitalization: textCapitalization,
      decoration: InputDecoration(
        counterText: counterText,
        isDense: isDense,
        errorMaxLines: 2,
        errorStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
          fontSize: responsiveFontSize(12),
          color: ThemeManager.errorColor,
        ),
        filled: true,
        counterStyle: Theme.of(
          context,
        ).textTheme.bodySmall?.copyWith(fontSize: responsiveFontSize(12)),
        fillColor: fillColor ?? const Color(0xFFFFF0EC),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(
            borderRadius ?? responsiveRadius(10),
          ),
          borderSide: BorderSide(
            color: focusedBorderColor ?? Colors.transparent,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(
            borderRadius ?? responsiveRadius(10),
          ),
          borderSide: BorderSide(color: borderColor ?? Colors.transparent),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(
            borderRadius ?? responsiveRadius(10),
          ),
          borderSide: BorderSide(color: ThemeManager.errorColor),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(
            borderRadius ?? responsiveRadius(10),
          ),
          borderSide: const BorderSide(color: ThemeManager.errorColor),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(
            borderRadius ?? responsiveRadius(10),
          ),
          borderSide: const BorderSide(color: Colors.transparent),
        ),
        contentPadding:
            contentPadding ??
            EdgeInsets.symmetric(
              horizontal: responsiveWidth(16),
              vertical: (maxLines != null && maxLines! > 1)
                  ? responsiveHeight(16)
                  : responsiveHeight(14),
            ),
        suffixIcon: suffixIcon is Widget
            ? suffixIcon
            : suffixIcon is String
            ? GestureDetector(
                onTap: pressOnSuffixIcon,
                child: Transform.scale(
                  scale: 0.35,
                  child: SvgAssetImage(imagePath: suffixIcon),
                ),
              )
            : null,
        prefixIconConstraints: BoxConstraints(
          minHeight: responsiveHeight(50),
          minWidth: responsiveWidth(44),
        ),
        prefixIcon: _buildPrefixIcon(),
        hintText: hint.tr(),
        hintStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
          fontSize: fontSize ?? responsiveFontSize(14),
          color: hintColor ?? const Color(0xFF8B899B),
          fontWeight: hintFontWeight ?? FontWeight.w500,
        ),
      ),
    );
  }

  Widget? _buildPrefixIcon() {
    if (prefixIcon == null) return null;

    final iconColor = prefixIconColor ?? const Color(0xFF856C5B);

    return Padding(
      padding: EdgeInsets.only(left: responsiveWidth(12)),
      child: GestureDetector(
        onTap: pressOnPrefixIcon,
        child: prefixIcon is Widget
            ? prefixIcon as Widget
            : prefixIcon is IconData
            ? Icon(prefixIcon as IconData, color: iconColor, size: 20)
            : prefixIcon is String
            ? Transform.scale(
                scale: 0.55,
                child: SvgAssetImage(
                  imagePath: prefixIcon as String,
                  color: iconColor,
                ),
              )
            : null,
      ),
    );
  }
}
