
// otp_title.dart
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class OTPTitle extends StatelessWidget {
  const OTPTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      'verification'.tr(),
      style: TextStyle(
        color: Colors.white,
        fontSize: 26,
        fontFamily: "Poppins",
        fontWeight: FontWeight.w400,
        letterSpacing: 2.86,
      ),
      textAlign: TextAlign.center,
    );
  }
}