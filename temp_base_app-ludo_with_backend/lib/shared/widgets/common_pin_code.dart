import 'package:flutter/material.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import '../../../../core/theme/app_colors.dart'; // update path if needed

class CommonPinCodeField extends StatelessWidget {
  final int length;
  final void Function(String)? onCompleted;
  final void Function(String)? onChanged;
  final double fieldHeight;
  final double fieldWidth;
  final double borderRadius;
  final TextStyle? textStyle;

  const CommonPinCodeField({
    Key? key,
    this.length = 4,
    this.onCompleted,
    this.onChanged,
    this.fieldHeight = 60,
    this.fieldWidth =70,
    this.borderRadius = 8,
    this.textStyle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return PinCodeTextField(
      appContext: context,
      length: length,
      obscureText: false,
      animationType: AnimationType.fade,
      pinTheme: PinTheme(
        shape: PinCodeFieldShape.box,
        borderRadius: BorderRadius.circular(borderRadius),
        fieldHeight: fieldHeight,
        fieldWidth: fieldWidth,
        activeColor: AppColors.whiteColor,
       inactiveColor: Colors.white54,
        selectedColor: AppColors.whiteColor,
        activeFillColor: Colors.transparent,
        inactiveFillColor: Colors.transparent,
        selectedFillColor: Colors.transparent,
      ),
      animationDuration: const Duration(milliseconds: 300),
      backgroundColor: Colors.transparent,
      enableActiveFill: true,
      textStyle: textStyle ??
          const TextStyle(
            color: AppColors.whiteColor,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      onCompleted: onCompleted,
      onChanged: onChanged ?? (value) {},
    );
  }
}
