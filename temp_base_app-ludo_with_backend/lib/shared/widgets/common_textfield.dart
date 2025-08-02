import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/theme/app_colors.dart';


class CommonTextField extends StatelessWidget {
  final String hintText;
  final TextEditingController? controller;
  final TextInputType keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final int? maxLength;
  final TextAlign textAlign;
  final TextStyle? textStyle;
  final TextStyle? hintStyle;
  final TextDirection hintTextDirection;
  final EdgeInsetsGeometry? contentPadding;
  final double borderRadius;
  final Function(String)? onChanged;
  final bool isFormField;final double? fontSize;

  const CommonTextField({
    Key? key,
    required this.hintText,
    this.controller,this.fontSize,
    this.keyboardType = TextInputType.text,
    this.inputFormatters,
    this.maxLength,
    this.textAlign = TextAlign.start,
    this.textStyle,
    this.hintStyle,
    this.hintTextDirection = TextDirection.ltr,
    this.contentPadding,
    required this.borderRadius ,
    this.onChanged,
    this.isFormField = false, // Toggle between TextField and TextFormField
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final decoration = InputDecoration(
      hintText: hintText,
      hintStyle: hintStyle ??
          TextStyle(
            color: const Color(0xFF8D8989),
            fontSize:fontSize,
            fontFamily: "Poppins",
            letterSpacing: 2,fontWeight: FontWeight.w400
          ),
      hintTextDirection: hintTextDirection,
      contentPadding: contentPadding ?? const EdgeInsets.symmetric(vertical: 12),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(borderRadius),
        borderSide: const BorderSide(color: AppColors.whiteColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(borderRadius),
        borderSide: const BorderSide(color: AppColors.whiteColor),
      ),
      counterText: "",
    );

    if (isFormField) {
      return TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        inputFormatters: inputFormatters,
        maxLength: maxLength,
        onChanged: onChanged,
        style: textStyle ?? const TextStyle(color: AppColors.whiteColor),
        cursorColor: AppColors.whiteColor,
        textAlign: textAlign,
        decoration: decoration,
      );
    }

    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      inputFormatters: inputFormatters,
      maxLength: maxLength,
      onChanged: onChanged,
      style: textStyle ?? const TextStyle(color: AppColors.whiteColor),
      cursorColor: AppColors.whiteColor,
      textAlign: textAlign,
      decoration: decoration,
    );
  }
}
