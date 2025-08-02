
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

class EmailInputField extends StatelessWidget {
  const EmailInputField({
    super.key,
    required this.onChanged,
    this.errorText,
  });

  final Function(String) onChanged;
  final String? errorText;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;  
    final screenHeight = MediaQuery.of(context).size.height;

    return Container(
      width: screenWidth * 0.85,
      height: screenHeight * 0.06,
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(19),
        border: Border.all(
          color: errorText != null ? Colors.red : Colors.white,
          width: 1.5,
        ),
      ),
      padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04),
      alignment: Alignment.center,
      child: TextField(
        keyboardType: TextInputType.emailAddress,
        onChanged: onChanged,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: 'enter_email'.tr(),
          hintStyle: const TextStyle(color: Colors.white54),
          errorText: errorText,
          errorStyle: const TextStyle(color: Colors.red),
        ),
      ),
    );
  }
}
